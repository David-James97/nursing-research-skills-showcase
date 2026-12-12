# SPDX-License-Identifier: MIT
# Two-visit synthetic GLS example. No external study data or package installation.
main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  usage <- "Usage: repeated_measures_synthetic_demo.R --out NEW_PRIVATE_DIRECTORY [--seed POSITIVE_INTEGER]"
  if (length(args) == 0L || length(args) %% 2L != 0L) stop(usage, call. = FALSE)
  keys <- args[seq.int(1L, length(args), 2L)]
  values <- args[seq.int(2L, length(args), 2L)]
  if (anyDuplicated(keys) || any(!keys %in% c("--out", "--seed")) || !"--out" %in% keys ||
      any(!nzchar(trimws(values)))) stop(usage, call. = FALSE)
  seed_text <- if ("--seed" %in% keys) values[match("--seed", keys)] else "1707"
  if (!grepl("^[0-9]+$", seed_text) || !is.finite(suppressWarnings(as.numeric(seed_text))) ||
      as.numeric(seed_text) < 1 || as.numeric(seed_text) > .Machine$integer.max) {
    stop("Seed must be a positive integer no greater than 2147483647", call. = FALSE)
  }
  seed <- as.integer(seed_text)
  out_arg <- values[match("--out", keys)]
  if (file.exists(out_arg) || dir.exists(out_arg)) stop("Output already exists", call. = FALSE)
  if (!dir.exists(dirname(out_arg))) stop("Output parent does not exist", call. = FALSE)
  parent <- normalizePath(dirname(out_arg), winslash = "/", mustWork = TRUE)
  out <- file.path(parent, basename(out_arg))
  # Keep generated records out of a Git working tree, including linked worktrees.
  ancestor <- parent
  repeat {
    if (file.exists(file.path(ancestor, ".git")) || dir.exists(file.path(ancestor, ".git"))) {
      stop("Use a private output directory outside a Git working tree", call. = FALSE)
    }
    next_ancestor <- dirname(ancestor)
    if (identical(next_ancestor, ancestor)) break
    ancestor <- next_ancestor
  }
  if (!requireNamespace("nlme", quietly = TRUE)) {
    stop("Package nlme is required; this script does not install packages", call. = FALSE)
  }
  script_arg <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)
  if (length(script_arg) != 1L) stop("Run this script with Rscript", call. = FALSE)
  script_path <- sub("^--file=", "", script_arg)
  script_md5 <- unname(tools::md5sum(script_path))
  if (is.na(script_md5)) stop("Cannot checksum the generating script", call. = FALSE)
  stage <- tempfile(pattern = ".repeated-demo-stage-", tmpdir = parent)
  if (!dir.create(stage, recursive = FALSE)) stop("Cannot create staging directory", call. = FALSE)
  stage <- normalizePath(stage, winslash = "/", mustWork = TRUE)
  completed <- FALSE
  on.exit({
    if (!completed && dir.exists(stage)) {
      # Delete only this freshly created staging directory after checking its boundary.
      actual <- normalizePath(stage, winslash = "/", mustWork = TRUE)
      if (identical(dirname(actual), parent) && startsWith(basename(actual), ".repeated-demo-stage-")) {
        unlink(actual, recursive = TRUE, force = TRUE)
      }
    }
  }, add = TRUE)

  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  set.seed(seed)
  n <- 80L
  baseline_score <- rnorm(n, mean = 50, sd = 6)
  baseline_c <- baseline_score - mean(baseline_score)
  assigned_group <- sample(rep(c(0L, 1L), each = n / 2L))
  synthetic_id <- sprintf("RM-SYN-%03d", seq_len(n))
  e4 <- rnorm(n, sd = 4)
  e8 <- 0.75 * e4 + rnorm(n, sd = sqrt(27))
  y4 <- 55 + 0.4 * baseline_c + 1.5 * assigned_group + e4
  y8 <- 57 + 0.6 * baseline_c + 3 * assigned_group + e8
  # P(missing week8) uses only original group and observed baseline/week4.
  missing_probability <- plogis(-1.4 + 0.35 * assigned_group +
    0.035 * baseline_c + 0.06 * (y4 - 55))
  missing8 <- runif(n) < missing_probability
  y8[missing8] <- NA_real_
  rm(e4, e8, missing_probability)
  if (!any(missing8) || any(vapply(0:1, function(g) sum(!missing8 & assigned_group == g), integer(1)) < 4L)) {
    stop("Seed produced an unsuitable teaching sample; choose another seed", call. = FALSE)
  }
  repeated <- data.frame(material_type = "synthetic", synthetic_id = rep(synthetic_id, each = 2L),
    assigned_group = rep(assigned_group, each = 2L), baseline_score = rep(baseline_score, each = 2L),
    baseline_c = rep(baseline_c, each = 2L), visit = rep(c("week4", "week8"), times = n),
    visit_index = rep(1:2, times = n), score = as.vector(rbind(y4, y8)),
    observed = as.vector(rbind(rep(TRUE, n), !missing8)),
    missing_reason = as.vector(rbind(rep("not_missing", n),
      ifelse(missing8, "simulated_dropout_after_week4", "not_missing"))))
  rm(y8)
  observed_data <- repeated[repeated$observed, , drop = FALSE]
  observed_data$visit <- factor(observed_data$visit, levels = c("week4", "week8"))
  contrasts(observed_data$visit) <- contr.treatment(c("week4", "week8"), base = 1)
  formula_text <- "score ~ visit * (assigned_group + baseline_c)"
  model_formula <- as.formula(formula_text)
  X <- model.matrix(model_formula, data = observed_data)
  expected_terms <- c("(Intercept)", "visitweek8", "assigned_group", "baseline_c",
    "visitweek8:assigned_group", "visitweek8:baseline_c")
  if (!identical(colnames(X), expected_terms) || qr(X)$rank != ncol(X)) {
    stop("Unexpected fixed-effect design or deficient rank", call. = FALSE)
  }
  control <- nlme::glsControl(msMaxIter = 200L, singular.ok = FALSE)
  fits <- list(
    unstructured_ml = nlme::gls(model_formula, data = observed_data,
      correlation = nlme::corSymm(form = ~ visit_index | synthetic_id),
      weights = nlme::varIdent(form = ~ 1 | visit), method = "ML", na.action = na.fail, control = control),
    compound_symmetry_ml = nlme::gls(model_formula, data = observed_data,
      correlation = nlme::corCompSymm(form = ~ 1 | synthetic_id),
      method = "ML", na.action = na.fail, control = control))
  observation_n <- nrow(observed_data)
  subject_n <- length(unique(observed_data$synthetic_id))
  parameter_n <- ncol(X)
  vcov_scale <- observation_n / (observation_n - parameter_n)
  ci_method <- "normal_Wald_nlme_ML_scaled_vcov"
  zcrit <- qnorm(0.975)
  model_rows <- primary_rows <- covariance_rows <- diagnostic_rows <- list()
  for (model in names(fits)) {
    fit <- fits[[model]]
    beta <- coef(fit)
    beta_cov <- vcov(fit)
    rho <- unname(coef(fit$modelStruct$corStruct, unconstrained = FALSE))
    sd_ratio <- c(week4 = 1, week8 = 1)
    if (model == "unstructured_ml") {
      sd_ratio <- coef(fit$modelStruct$varStruct, unconstrained = FALSE, allCoef = TRUE)[c("week4", "week8")]
    }
    marginal_sd <- fit$sigma * sd_ratio
    Sigma <- outer(marginal_sd, marginal_sd) * matrix(c(1, rho, rho, 1), 2L)
    eigenvalues <- eigen(Sigma, symmetric = TRUE, only.values = TRUE)$values
    if (length(rho) != 1L || any(!is.finite(c(beta, beta_cov, Sigma))) || min(eigenvalues) <= 0 ||
        any(diag(beta_cov) <= 0) || nobs(fit) != observation_n || !identical(names(beta), expected_terms)) {
      stop("Invalid fitted model or covariance", call. = FALSE)
    }
    # Independent GLS algebra verifies the package's ML N/(N-p) covariance scaling.
    information <- matrix(0, parameter_n, parameter_n)
    rhs <- numeric(parameter_n)
    for (id in unique(observed_data$synthetic_id)) {
      rows <- which(observed_data$synthetic_id == id)
      vi <- observed_data$visit_index[rows]
      inverse_V <- solve(Sigma[vi, vi, drop = FALSE])
      Xi <- X[rows, , drop = FALSE]
      information <- information + crossprod(Xi, inverse_V %*% Xi)
      rhs <- rhs + drop(crossprod(Xi, inverse_V %*% observed_data$score[rows]))
    }
    manual_cov <- solve(information)
    beta_difference <- max(abs(drop(manual_cov %*% rhs) - beta))
    covariance_difference <- max(abs(manual_cov * vcov_scale - beta_cov))
    if (beta_difference > 1e-6 || covariance_difference > 1e-6) {
      stop("Manual GLS check failed: inspect nlme covariance scaling", call. = FALSE)
    }
    se <- sqrt(diag(beta_cov))
    model_rows[[model]] <- data.frame(model = model, term = names(beta), estimate = unname(beta),
      std_error = unname(se), ci_low = unname(beta - zcrit * se), ci_high = unname(beta + zcrit * se),
      p_value = unname(2 * pnorm(-abs(beta / se))))
    contrast <- setNames(rep(0, length(beta)), names(beta))
    contrast[c("assigned_group", "visitweek8:assigned_group")] <- 1
    estimate <- sum(contrast * beta)
    std_error <- sqrt(drop(t(contrast) %*% beta_cov %*% contrast))
    covariance_label <- if (model == "unstructured_ml") "unstructured_2x2" else "compound_symmetry_equal_variances"
    primary_rows[[model]] <- data.frame(model = model, estimate = estimate, std_error = std_error,
      ci_low = estimate - zcrit * std_error, ci_high = estimate + zcrit * std_error,
      p_value = 2 * pnorm(-abs(estimate / std_error)), ci_method = ci_method,
      subject_n = subject_n, observation_n = observation_n,
      missing_assumption = "MAR_given_observed_group_baseline_week4", covariance_structure = covariance_label)
    covariance_rows[[model]] <- data.frame(model = model, var_week4 = Sigma[1, 1], var_week8 = Sigma[2, 2],
      cov_week4_week8 = Sigma[1, 2], correlation = rho)
    normalized_residuals <- resid(fit, type = "normalized")
    diagnostic_rows[[model]] <- data.frame(model = model,
      metric = c("subject_n", "observation_n", "fixed_parameter_n", "nlme_ml_vcov_scale",
        "log_likelihood", "min_covariance_eigenvalue", "manual_gls_beta_max_abs_difference",
        "manual_scaled_vcov_max_abs_difference", "max_abs_normalized_residual", "fit_returned_without_error"),
      value = c(subject_n, observation_n, parameter_n, vcov_scale, as.numeric(logLik(fit)), min(eigenvalues),
        beta_difference, covariance_difference, max(abs(normalized_residuals)), 1))
  }
  model_results <- do.call(rbind, unname(model_rows))
  primary <- do.call(rbind, unname(primary_rows))
  covariance <- do.call(rbind, unname(covariance_rows))
  diagnostics <- do.call(rbind, unname(diagnostic_rows))
  flow <- do.call(rbind, lapply(0:1, function(g) do.call(rbind, lapply(c("baseline", "week4", "week8"), function(v) {
    observed_n <- if (v == "baseline") sum(assigned_group == g) else
      sum(repeated$assigned_group == g & repeated$visit == v & repeated$observed)
    data.frame(assigned_group = g, visit = v, randomized_n = sum(assigned_group == g),
      observed_n = observed_n, missing_n = sum(assigned_group == g) - observed_n)
  }))))
  example_version <- "repeated-measures-demo-1"
  ledger <- data.frame(contract_version = "0.2.0", result_id = paste0("RM-week8-", primary$model),
    data_version = example_version, question = "Week8 adjusted mean difference: original group 1 minus 0",
    design = "synthetic_individual_parallel_randomized_two_followups", model = primary$model,
    analysis_unit = "participant", model_n = subject_n, outcome = "fictional_score_at_week8",
    term = "assigned_group + visitweek8:assigned_group", estimate = primary$estimate,
    scale = "adjusted_mean_difference", ci_level = 0.95, ci_low = primary$ci_low, ci_high = primary$ci_high,
    p_value = primary$p_value, missing_strategy = "observed_data_ML_under_MAR_no_imputation",
    software_version = paste(R.version.string, "nlme", as.character(utils::packageVersion("nlme"))),
    script_id = "repeated_measures_synthetic_demo.R",
    output_location = paste0("primary-comparison.csv:", primary$model),
    verification_status = "computed_diagnostics_require_review")
  csv_outputs <- list("repeated-data.csv" = repeated, "sample-flow.csv" = flow,
    "model-results.csv" = model_results, "primary-comparison.csv" = primary,
    "covariance.csv" = covariance, "analysis-results.csv" = ledger, "diagnostics.csv" = diagnostics)
  for (name in names(csv_outputs)) {
    write.csv(csv_outputs[[name]], file.path(stage, name), row.names = FALSE, na = "NA")
  }
  observed_checksum_path <- file.path(stage, ".observed-data-checksum.csv")
  write.csv(observed_data, observed_checksum_path, row.names = FALSE, na = "NA")
  observed_md5 <- unname(tools::md5sum(observed_checksum_path))
  unlink(observed_checksum_path)
  data_md5 <- unname(tools::md5sum(file.path(stage, "repeated-data.csv")))
  capture.output(sessionInfo(), file = file.path(stage, "session-info.txt"))
  pdf(file.path(stage, "diagnostic-plots.pdf"), width = 9, height = 8,
    title = "Synthetic two-visit GLS diagnostics")
  tryCatch({
    for (model in names(fits)) {
      fit <- fits[[model]]
      r <- resid(fit, type = "normalized")
      par(mfrow = c(2, 2), mar = c(4, 4, 3, 1), oma = c(0, 0, 2, 0))
      plot(fitted(fit), r, xlab = "Fitted score", ylab = "Normalized residual", main = "Residuals vs fitted", pch = 16, col = "#376A7C")
      abline(h = 0, lty = 2, col = "grey40")
      qqnorm(r, main = "Normal Q-Q: normalized residual", pch = 16, col = "#376A7C")
      qqline(r, col = "#90485B")
      boxplot(r ~ observed_data$visit, xlab = "Visit", ylab = "Normalized residual", main = "Residuals by visit", col = c("#BFD5DE", "#DBC1C8"))
      plot(fitted(fit), sqrt(abs(r)), xlab = "Fitted score", ylab = "sqrt(abs(normalized residual))", main = "Residual spread", pch = 16, col = "#376A7C")
      mtext(paste(model, "- synthetic; plots require review"), outer = TRUE)
    }
  }, finally = dev.off())
  missing_n <- sum(missing8)
  methods_results <- c("# \u4e24\u6b21\u968f\u8bbf\u5408\u6210\u6559\u5b66\u793a\u4f8b\uff1a\u65b9\u6cd5\u4e0e\u7ed3\u679c", "",
    "\u6240\u6709\u8bb0\u5f55\u5747\u4e3a\u65b0\u751f\u6210\u7684\u5408\u6210\u6750\u6599\u3002score \u662f\u865a\u6784\u8fde\u7eed\u5206\u6570\uff0c\u6ca1\u6709\u4e34\u5e8a\u91cf\u8868\u6765\u6e90\u3001\u8303\u56f4\u3001\u9608\u503c\u6216\u4e34\u5e8a\u91cd\u8981\u6027\u89e3\u91ca\uff1b80\u4eba\u4ec5\u4e3a\u6559\u5b66\u8bbe\u7f6e\uff0c\u6ca1\u6709\u771f\u5b9e\u6837\u672c\u91cf\u6216\u529f\u6548\u4f9d\u636e\u3002", "",
    "## \u65b9\u6cd5", "",
    sprintf("\u5148\u751f\u621080\u4eba\u7684\u5b8c\u6574\u57fa\u7ebf\uff0c\u518d\u968f\u673a\u6392\u5217\u4e24\u7ec4\u540440\u4e2a\u5206\u914d\u6807\u7b7e\u3002\u4fdd\u7559\u539f\u5206\u914d\uff1b\u57fa\u7ebf\u6309\u5168\u4f5380\u4eba\u7684\u5747\u503c\u4e2d\u5fc3\u5316\u3002\u7b2c4\u5468\u5747\u6709\u89c2\u5bdf\uff0c\u7b2c8\u5468\u6709%d\u4eba\u7f3a\u5931\u3002\u8f93\u51fa\u4fdd\u7559\u5168\u90e8160\u4e2a\u8ba1\u5212\u968f\u8bbf\u884c\uff0c\u7f3a\u5931\u5206\u6570\u4e3aNA\uff1b\u6a21\u578b\u4f7f\u7528%d\u4eba\u3001%d\u6761\u5df2\u89c2\u5bdf\u8bb0\u5f55\u3002", missing_n, subject_n, observation_n),
    "\u7b2c4\u30018\u5468\u6761\u4ef6\u5747\u503c\u5206\u522b\u4e3a55 + 0.4 \u00d7 baseline_c + 1.5 \u00d7 assigned_group\u548c57 + 0.6 \u00d7 baseline_c + 3 \u00d7 assigned_group\u3002\u9ad8\u65af\u8bef\u5dee\u7684\u751f\u6210\u65b9\u5dee\u5206\u522b\u4e3a16\u300136\uff0c\u534f\u65b9\u5dee\u4e3a12\uff1b\u8fd9\u4e9b\u751f\u6210\u53c2\u6570\u4e0d\u66ff\u4ee3\u62df\u5408\u7ed3\u679c\u3002\u7b2c8\u5468\u7f3a\u5931\u6982\u7387\u7684logit\u4e3a-1.4 + 0.35 \u00d7 assigned_group + 0.035 \u00d7 baseline_c + 0.06 \u00d7 (week4_score - 55)\uff0c\u53ea\u4f9d\u8d56\u5df2\u89c2\u5bdf\u4fe1\u606f\uff0c\u4e0d\u4f9d\u8d56\u672a\u89c2\u5bdf\u7b2c8\u5468\u5206\u6570\u3002",
    "\u4e3b\u6a21\u578b\u4f7f\u7528nlme::gls\u7684ML\u62df\u5408\uff0c\u56fa\u5b9a\u90e8\u5206\u4e3ascore ~ visit * (assigned_group + baseline_c)\uff0cweek4\u4e3a\u53c2\u7167\uff0cvisit_index\u4e3a1\u30012\uff1bcorSymm\u548cvarIdent\u8054\u5408\u7ed9\u51fa\u4e24\u4e2a\u968f\u8bbf\u7684\u975e\u7ed3\u6784\u5316\u534f\u65b9\u5dee\u3002\u654f\u611f\u6027\u6a21\u578b\u4fdd\u7559\u5b8c\u5168\u76f8\u540c\u7684\u56fa\u5b9a\u90e8\u5206\u548c\u89c2\u5bdf\u6837\u672c\uff0c\u4f7f\u7528corCompSymm\u4e14\u4e0d\u52a0\u5f02\u65b9\u5dee\u6743\u91cd\uff0c\u7ea6\u675f\u4e24\u4e2a\u968f\u8bbf\u65b9\u5dee\u76f8\u7b49\u3002",
    "\u4e3b\u8981\u76ee\u6807\u662f\u540c\u4e00\u57fa\u7ebf\u5206\u6570\u4e0b\uff0c\u7b2c8\u5468\u539f\u5206\u914d\u7ec41\u51cf\u7ec40\u7684\u8c03\u6574\u540e\u5747\u503c\u5dee\uff1aassigned_group + visitweek8:assigned_group\u3002\u4ea4\u4e92\u9879\u5355\u72ec\u8868\u793a\u7ec4\u95f4\u5dee\u5f02\u4ece\u7b2c4\u5468\u5230\u7b2c8\u5468\u7684\u53d8\u5316\uff0c\u4e0d\u80fd\u4ee3\u66ff\u7b2c8\u5468\u7ec4\u95f4\u5dee\u3002",
    sprintf("\u6807\u51c6\u8bef\u76f4\u63a5\u53d6vcov(fit)\uff1anlme\u7684ML\u62df\u5408\u9ed8\u8ba4\u5c06\u672a\u7ecf\u5c3a\u5ea6\u4fee\u6b63\u7684GLS\u7cfb\u6570\u534f\u65b9\u5dee\u4e58N/(N-p)=%.8f\uff0c\u5176\u4e2dN=%d\u4e3a\u89c2\u5bdf\u884c\u6570\u3001p=%d\u4e3a\u56fa\u5b9a\u53c2\u6570\u6570\u3002\u5df2\u7528\u624b\u5de5GLS\u4ee3\u6570\u6838\u5bf9\u8be5\u5c3a\u5ea6\u4fee\u6b63\uff1bN-p\u4e0d\u662f\u72ec\u7acb\u5bf9\u8c61\u5c42\u9762\u7684\u81ea\u7531\u5ea6\u3002\u9884\u8bbe95%%\u6b63\u6001Wald\u533a\u95f4\u4e3a\u4f30\u8ba1\u503c\u00b1qnorm(0.975)\u00d7SE\uff0c\u53cc\u4fa7P\u503c\u75282\u00d7pnorm(-abs(\u4f30\u8ba1\u503c/SE))\u3002\u4e0d\u91c7\u7528summary.gls\u7684t\u68c0\u9a8c\uff0c\u4e5f\u672a\u4f7f\u7528Kenward-Roger\u6216Satterthwaite\u5c0f\u6837\u672c\u6821\u6b63\u3002", vcov_scale, observation_n, parameter_n), "",
    "## \u672c\u6b21\u7ed3\u679c", "",
    sprintf("\u975e\u7ed3\u6784\u5316\u4e3b\u6a21\u578b\uff1a\u7b2c8\u5468\u8c03\u6574\u540e\u5747\u503c\u5dee %.3f\uff0cSE %.3f\uff0c95%%CI %.3f\u81f3%.3f\uff0cP=%.4g\u3002", primary$estimate[1], primary$std_error[1], primary$ci_low[1], primary$ci_high[1], primary$p_value[1]),
    sprintf("\u590d\u5408\u5bf9\u79f0\u654f\u611f\u6027\u6a21\u578b\uff1a\u7b2c8\u5468\u8c03\u6574\u540e\u5747\u503c\u5dee %.3f\uff0cSE %.3f\uff0c95%%CI %.3f\u81f3%.3f\uff0cP=%.4g\u3002\u4e24\u6a21\u578b\u5747\u7eb3\u5165%d\u4eba\u3001%d\u6761\u89c2\u5bdf\uff1b\u5dee\u5f02\u7528\u4e8e\u68c0\u67e5\u534f\u65b9\u5dee\u5047\u8bbe\u5f71\u54cd\uff0c\u4e0d\u9009\u62e9\u8f83\u663e\u8457\u8005\u4f5c\u4e3a\u4e3b\u7ed3\u679c\u3002", primary$estimate[2], primary$std_error[2], primary$ci_low[2], primary$ci_high[2], primary$p_value[2], subject_n, observation_n), "",
    "## \u8fb9\u754c\u4e0e\u590d\u6838", "",
    "\u672c\u4f8b\u7531\u5df2\u77e5\u751f\u6210\u673a\u5236\u6784\u9020MAR\uff08\u968f\u673a\u7f3a\u5931\uff09\uff0c\u771f\u5b9e\u7814\u7a76\u4e0d\u80fd\u4ec5\u51ed\u89c2\u5bdf\u6570\u636e\u8bc1\u660eMAR\u3002\u4e24\u6a21\u578b\u90fd\u4f9d\u8d56MAR\u53ca\u5747\u503c/\u534f\u65b9\u5dee\u6a21\u578b\u5047\u8bbe\uff1b\u66f4\u6362\u534f\u65b9\u5dee\u7ed3\u6784\u4e0d\u662fMNAR\uff08\u975e\u968f\u673a\u7f3a\u5931\uff09\u7a33\u5065\u6027\u68c0\u9a8c\u3002\u4e0d\u505aLOCF\uff08\u672b\u6b21\u89c2\u5bdf\u7ed3\u8f6c\uff09\u3001\u586b0\u6216\u63d2\u8865\uff1b\u672a\u89c2\u5bdf\u7b2c8\u5468\u771f\u503c\u4e0d\u5199\u5165\u8f93\u51fa\u3002",
    "\u672c\u4f8b\u672a\u6a21\u62df\u6362\u7ec4\u6216\u5176\u4ed6\u6cbb\u7597\u540e\u4e8b\u4ef6\uff08ICE\uff09\uff0c\u53ea\u6f14\u793a\u4e24\u6b21\u968f\u8bbf\u3001\u6309\u539f\u5206\u914d\u7684\u89c2\u5bdf\u6570\u636e\u5206\u6790\uff1b\u4e0d\u5ba3\u79f0\u89e3\u51b3\u6240\u6709ITT\uff08\u610f\u5411\u6cbb\u7597\uff09\u95ee\u9898\u3001\u4efb\u610f\u65f6\u70b9\u3001\u591a\u5c42\u6216\u590d\u6742\u7eb5\u5411\u8bbe\u8ba1\u3002\u8bca\u65ad\u56fe\u987b\u4eba\u5de5\u590d\u6838\uff0c\u751f\u6210\u56fe\u6216\u62df\u5408\u6210\u529f\u4e0d\u7b49\u4e8e\u6a21\u578b\u5047\u8bbe\u6210\u7acb\u3002\u5408\u6210\u7ed3\u679c\u4e0d\u6784\u6210\u771f\u5b9e\u62a4\u7406\u6548\u679c\u6216\u4e34\u5e8a\u610f\u4e49\u8bc1\u636e\u3002", "",
    "## Short English counterpart / \u82f1\u6587\u7b80\u8ff0", "",
    sprintf("Eighty fictional participants were randomly assigned 1:1. All baseline and week4 scores were observed; %d week8 scores were missing under a specified MAR mechanism. ML GLS models used visit-specific group and baseline effects with either unstructured or equal-variance compound-symmetry covariance. Both included %d participants and %d observed records.", missing_n, subject_n, observation_n),
    sprintf("The primary week8 contrast (original group 1 minus 0) was %.3f (95%% normal-Wald CI %.3f to %.3f). Standard errors use nlme's default ML N/(N-p)-scaled vcov, not a small-sample degrees-of-freedom correction. The covariance sensitivity analysis also assumes MAR and does not assess MNAR robustness. These synthetic results have no clinical interpretation.", primary$estimate[1], primary$ci_low[1], primary$ci_high[1]), "",
    sprintf("\u590d\u73b0\u4fe1\u606f\uff1a\u811a\u672c\u7248\u672c%s\uff1b\u79cd\u5b50%d\uff1b\u8fd0\u884c\u72b6\u6001\u3001\u811a\u672c\u6821\u9a8c\u548c\u3001\u751f\u6210\u6570\u636e\u53ca\u89c2\u5bdf\u6570\u636e\u6821\u9a8c\u548c\u89c1run-summary.csv\u3002", example_version, seed))
  writeLines(enc2utf8(methods_results), file.path(stage, "methods-results.md"), useBytes = TRUE)
  run_summary <- data.frame(field = c("status", "material_type", "example_version", "script_id", "script_md5",
    "seed", "rng_kind", "software", "nlme_version", "input_source", "generated_data_md5", "observed_data_md5",
    "fixed_formula", "subject_n", "observation_n", "fixed_parameter_n", "nlme_ml_vcov_scale", "ci_method",
    "missing_week8_n", "diagnostic_status"),
    value = c("completed", "synthetic", example_version, "repeated_measures_synthetic_demo.R", script_md5,
      as.character(seed), paste(RNGkind(), collapse = "/"), R.version.string, as.character(utils::packageVersion("nlme")),
      "generated_in_script_no_external_input", data_md5, observed_md5, formula_text, as.character(subject_n),
      as.character(observation_n), as.character(parameter_n), sprintf("%.16g", vcov_scale), ci_method,
      as.character(missing_n), "plots_require_review"))
  write.csv(run_summary, file.path(stage, "run-summary.csv"), row.names = FALSE)
  writeLines(c("COMPLETED: synthetic two-visit teaching workflow only.",
    paste("Example version:", example_version), paste("Seed:", seed),
    paste("Software:", R.version.string), paste("nlme version:", as.character(utils::packageVersion("nlme"))),
    paste("Participants:", subject_n), paste("Observed records:", observation_n),
    paste("Missing week8 records:", missing_n), paste("Fixed formula:", formula_text),
    paste("Models:", paste(names(fits), collapse = ", ")),
    "Primary contrast: assigned_group + visitweek8:assigned_group (week8 original group 1 minus 0).",
    paste("CI method:", ci_method),
    sprintf("nlme ML vcov scale N/(N-p): %.16g (N=%d observed rows, p=%d fixed parameters).",
      vcov_scale, observation_n, parameter_n),
    "95% normal-Wald CI and two-sided normal P value; no summary.gls t inference or KR/Satterthwaite correction.",
    "Both covariance models assume MAR; this does not assess MNAR robustness.",
    "Diagnostic status: plots_require_review. Model assumptions have not been declared satisfied."),
    file.path(stage, "analysis.log"))
  expected_files <- c(names(csv_outputs), "session-info.txt", "diagnostic-plots.pdf", "methods-results.md",
    "run-summary.csv", "analysis.log")
  paths <- file.path(stage, expected_files)
  if (!all(file.exists(paths)) || any(file.info(paths)$size <= 0)) stop("Artifact incomplete", call. = FALSE)
  # Publish only a complete directory; never replace an existing destination.
  if (file.exists(out) || dir.exists(out)) stop("Output appeared during execution; refusing overwrite", call. = FALSE)
  if (!file.rename(stage, out)) stop("Cannot publish completed output directory", call. = FALSE)
  completed <- TRUE
  message("Completed synthetic two-visit example; diagnostic plots require review.")
}
tryCatch(main(), error = function(e) {
  message("FAILED: ", conditionMessage(e))
  quit(save = "no", status = 1L)
})
