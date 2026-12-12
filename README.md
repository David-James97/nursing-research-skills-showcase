# Nursing Research Buddy · 护研搭子

**18 open-source AI skills for nursing students and researchers** · v0.7.0 · MIT

[Browse 18 skills](SKILLS.md) · [Read a worked example](EXAMPLE.md) · [Inspect the R code](repeated_measures_synthetic_demo.R) · [Get the full source](nursing-research-skills-v0.7.0.zip)

How do you turn a nursing research question into an analysis that someone else can check? This toolkit gives an AI assistant the instructions, templates and scripts to help a researcher trace a claim back to its source, check the data and report what the analysis actually found.

护研搭子为护理研究生和研究人员提供 18 项可独立使用的 AI 技能。你可以从一篇论文、一份研究设计或一张结果表开始，逐步核对依据、分析过程与写作表述。

## A question from the classroom / 一个课堂问题

**A follow-up dataset has 134 observed scores. How many people took part?**

In this synthetic exercise, 80 people completed week 4 and 54 returned at week 8. Counting the rows as participants would overstate the sample. The [R example](repeated_measures_synthetic_demo.R) shows how to check the counts and estimate the adjusted difference between groups at week 8.

**134 条随访记录对应多少人？** 在这个合成案例中，80 人完成第 4 周测量，54 人完成第 8 周测量。模型使用 134 条记录，研究对象仍为 80 人。[案例与参考结果](EXAMPLE.md)还解释了为什么组别与时间的交互系数不能直接当作第 8 周组间差。

| Step / 步骤 | What to check / 核对内容 |
| --- | --- |
| Design / 研究设计 | Specify the week-8 comparison before fitting the model. 预先明确比较时点与方向。 |
| Data / 数据 | Count participants, visits and missing outcomes separately. 区分人数、访次和缺失结局。 |
| Analysis / 统计 | Fit two covariance structures and compare estimates. 对照两种协方差结构下的估计。 |
| Writing / 写作 | Report uncertainty and missing-data assumptions. 保留区间估计与缺失机制假设。 |

## Try it / 复现示例

1. Download the [original ZIP](nursing-research-skills-v0.7.0.zip) and [SHA-256 checksum](nursing-research-skills-v0.7.0.sha256). Extract the archive and open the folder containing `skills/` and `examples/`. 下载并校验原始发布包，解压后进入项目根目录。
2. With R and `nlme` available, run the command below. Use a fresh output directory outside any Git working tree. 需要 R 和 `nlme`，输出目录须为 Git 工作树外尚不存在的新目录。

```sh
Rscript --vanilla skills/nursing-statistics/scripts/repeated_measures_synthetic_demo.R --out ../repeated-demo-1707 --seed 1707
```

3. Compare `sample-flow.csv` and `primary-comparison.csv` with the [reference results](EXAMPLE.md). The script generates fictional data. Use the [release checks](VALIDATION.md) to see which tests ran and what remains uncertain. 示例仅使用虚构数据，运行记录和测试范围见[版本核验](VALIDATION.md)。

## Source and license / 来源与许可

This is a public showcase of the existing **November 4, 2026** release of `GuoZheng-de-BaBa/nursing-research-skills`. The archive preserves the original 384 files, including both guides, the 18 skill folders, examples, tests, third-party notices and publication manifest. The pages here provide reading copies of selected material. Repository history and community activity belong to the original project.

本仓库展示 2026 年 11 月 4 日发布的既有项目 v0.7.0。完整压缩包保留原始内容与署名，网页提供部分材料的阅读版。请以本页的发布包为准，包内旧仓库链接可能无法访问。

Original work is available under the [MIT License](LICENSE). See `THIRD_PARTY_NOTICES.md` and `licenses/` in the archive for third-party material. 项目用于科研与教学，请勿将患者或未公开研究资料上传到公共仓库。
