# Nursing Research Buddy · 护研搭子

**24 modular AI skills for nursing and health research** · **v1.1.0** · [中文主页](README.md)

[**Download the complete ZIP**](https://github.com/David-James97/nursing-research-skills-showcase/releases/download/v1.1.0/nursing-research-skills-v1.1.0.zip) · [SHA-256 file](https://github.com/David-James97/nursing-research-skills-showcase/releases/download/v1.1.0/nursing-research-skills-v1.1.0.zip.sha256) · [Release](https://github.com/David-James97/nursing-research-skills-showcase/releases/tag/v1.1.0) · [Installation](INSTALL.md) · [Full catalog](SKILLS.md) · [Nine practical exercises](WORKFLOWS.md)

A follow-up table contains 134 observations from 80 people. Which number belongs in the abstract? A survey reports the proportion of hospitals providing guidance. Can the same number describe how many patients received it? A reviewer requests a stronger conclusion. Which part of that request can the evidence support?

Nursing Research Buddy helps students, clinical nurses and researchers work through questions like these with a compatible AI application. Each skill defines a task, the inputs needed to answer it and a way to check the result. You can install a single skill for a specific problem or combine several across a project.

The distribution includes instructions, reference notes, templates, fictional examples and selected Python and R tools. You supply the AI host and any software, subscriptions or data permissions required for your work. Many teaching materials are in Chinese. This guide includes English prompts, worked answers and the exact skill identifiers.

> New restricted content is for personal, non-commercial use only. You may publish your own research and share the official project link. Written permission is required to modify or redistribute restricted content, including unchanged copies. [Bilingual terms](LICENSE) · [Scope](LICENSE_SCOPE.md)

## What changes in v1.1.0

The same 24 skill names now cover more of the decisions that arise between drafts. Each of the 12 new worksheets is optional. Nine support a local check with Python's standard library. Three help a human reviewer examine comparisons, related reports and slide titles.

**A fictional example.** A workshop invited 120 people. Ninety returned a survey and 81 provided eligible responses. All 81 answered a question about returning. Of those, 27 would attend again. The proportion is 27/81 (33.3%) among eligible respondents. The other two denominators describe different stages. If the author has approved a change to the table note only, revise that note in a copy and flag the abstract for review.

|When you need to…|Try this first|What to look for|
|---|---|---|
|Explain a result in clearer prose|`$nursing-manuscript-writing`|Identify what a model paragraph does. Trace each factual statement to the current analysis or an external source.|
|Revise a table without changing the rest of a draft|`$nursing-project-control`|List the approved locations, the source version, and other locations that need checking.|
|Check a database search|`$nursing-literature-search`|Separate indexed records, actual runs and records used to adjust the query. State the denominator for the known set.|
|Investigate disagreeing papers|`$nursing-topic-evaluation`|Compare the construct, time point, population and effect measure. Identify an observation that would distinguish two explanations.|
|Move a questionnaire online|`$nursing-questionnaire`|Check the instrument version, scoring source and permission for electronic administration separately.|
|Review a paper with missing supplements|`$nursing-peer-review`|Separate inaccessible files, missing reporting and risk of bias. Point to the relevant version and location.|
|Trace an outcome across reports|`$nursing-review-writing`|Compare the dated registration and amendments with each report and follow-up. Keep uncertainty explicit.|
|Test an editable diagram|`$nursing-mechanism-figure`|Move the nodes, save, reopen and check the connectors. Name any parts that remain raster images.|

[Worked guide and offline example in Chinese](PRACTICE.md) · [Release notes](RELEASE_NOTES.md) · [Previous version](https://github.com/David-James97/nursing-research-skills-showcase/releases/tag/v1.0.0)

## Try a question before installing anything

At two fictional reading desks, each visitor chose one desk and could take one card. The only recorded outcome was taking a card.

|Session|Desk A|Desk B|A minus B, percentage points|
|---|---:|---:|---:|
|Morning|36 / 100|24 / 100|+12.0|
|Evening|15 / 100|30 / 100|−15.0|
|Overall|51 / 200|54 / 200|−1.5|

![Differences in card uptake with approximate confidence intervals in the fictional reading-desk exercise](reading-desk.svg)

```text
$nursing-writing-judgment
Each visitor chose one desk. Morning uptake was 36/100 at A and 24/100 at B.
Evening uptake was 15/100 at A and 30/100 at B.
Can I write that the two desks were equally effective?
Give one accurate results sentence, explain what is missing and suggest
one additional observation that could help interpret the pattern.
```

**A defensible answer.** Overall, 25.5% of visitors at desk A took a card compared with 27.0% at desk B, a difference of −1.5 percentage points (approximate 95% CI, −10.1 to 7.1). The observed difference changed direction between sessions.

The confidence interval alone cannot establish equivalence. Visitors chose their desk, actual reading was never measured and the exercise did not directly test the difference between sessions. A record of when each desk ran out of cards could help assess one explanation for the evening pattern.

[Check the calculation](READING-DESK.md) · [Try the deliberately incorrect table](WORKFLOWS.md#lab6)

## Choose one primary task

Start with the deliverable you need. If a claim needs checking, verify its source before editing its language. If a figure conflicts with the abstract, reconcile the underlying result before changing either file. The links below open the detailed Chinese reference for each skill.

### Planning and project records

|Skill and identifier|Use it to|
|---|---|
|[Topic evaluation](SKILLS.md#nursing-topic-evaluation)<br>`$nursing-topic-evaluation`|Compare the contribution, overlap, feasibility and workload of competing questions.|
|[Study design](SKILLS.md#nursing-research-design)<br>`$nursing-research-design`|Map a question to recruitment, measurement, timing, comparisons and missing observations.|
|[Project coordination](SKILLS.md#nursing-project-control)<br>`$nursing-project-control`|Resolve competing versions and identify which dependent tasks can proceed.|
|[Research log](SKILLS.md#nursing-research-log)<br>`$nursing-research-log`|Record completed decisions, supporting evidence, deviations and affected outputs.|

### Literature and evidence

|Skill and identifier|Use it to|
|---|---|
|[Literature search](SKILLS.md#nursing-literature-search)<br>`$nursing-literature-search`|Build database-specific strategies, distinguish planned searches from actual runs and document updates.|
|[Paper reading](SKILLS.md#nursing-paper-reader)<br>`$nursing-paper-reader`|Explain a difficult passage, table or figure in context, with bilingual terminology where useful.|
|[Evidence check](SKILLS.md#nursing-evidence-check)<br>`$nursing-evidence-check`|Locate support for a claim and identify gaps in the population, design or measured outcome.|
|[Reference check](SKILLS.md#nursing-reference-check)<br>`$nursing-reference-check`|Match in-text citations to records, identifiers, publication status and the surrounding claim.|

### Measurement and analysis

|Skill and identifier|Use it to|
|---|---|
|[Questionnaires](SKILLS.md#nursing-questionnaire)<br>`$nursing-questionnaire`|Check versions, permission, item coding, branching and scoring against test responses.|
|[Data stewardship](SKILLS.md#nursing-data-stewardship)<br>`$nursing-data-stewardship`|Identify record units, visit keys, missing-value meanings and permitted uses.|
|[Statistics](SKILLS.md#nursing-statistics)<br>`$nursing-statistics`|Specify a comparison, plan or run an authorized analysis and document the estimates and uncertainty.|
|[Result audit](SKILLS.md#nursing-result-audit)<br>`$nursing-result-audit`|Reconcile results across displays and separate consistency checks from independent recalculation.|

### Writing and revision

|Skill and identifier|Use it to|
|---|---|
|[Manuscript writing](SKILLS.md#nursing-manuscript-writing)<br>`$nursing-manuscript-writing`|Draft empirical sections around the study as conducted and the main comparison.|
|[Cross-sectional writing](SKILLS.md#nursing-cross-sectional-writing)<br>`$nursing-cross-sectional-writing`|Trace survey denominators, measurement windows and the limits of temporal claims.|
|[Review writing](SKILLS.md#nursing-review-writing)<br>`$nursing-review-writing`|Group multiple reports of one study and synthesize comparable outcomes without double counting.|
|[Writing judgment](SKILLS.md#nursing-writing-judgment)<br>`$nursing-writing-judgment`|Identify the exact wording that changes a claim and explain how to keep the supported finding.|
|[Academic editing](SKILLS.md#nursing-academic-polishing)<br>`$nursing-academic-polishing`|Improve language and flow while preserving confirmed meaning, numbers and qualifications.|

### Visual communication

|Skill and identifier|Use it to|
|---|---|
|[Scientific figures](SKILLS.md#nursing-scientific-figure)<br>`$nursing-scientific-figure`|Choose a display, check uncertainty and axes, then inspect exports and the embedded version.|
|[Mechanism diagrams](SKILLS.md#nursing-mechanism-figure)<br>`$nursing-mechanism-figure`|Distinguish associations and hypotheses, documenting the evidence behind each edge.|
|[Presentations](SKILLS.md#nursing-paper-presentation)<br>`$nursing-paper-presentation`|Connect slide claims to figures, speaking notes and likely questions.|

### Review, submission and disclosure

|Skill and identifier|Use it to|
|---|---|
|[Peer review](SKILLS.md#nursing-peer-review)<br>`$nursing-peer-review`|Rank concerns by impact and give specific locations and supporting evidence.|
|[Reviewer responses](SKILLS.md#nursing-review-response)<br>`$nursing-review-response`|Split compound requests and link each reply to the verified change or a reasoned explanation.|
|[Journal submission](SKILLS.md#nursing-journal-submission)<br>`$nursing-journal-submission`|Check current journal requirements, declarations, files and the exact scope of authorization.|
|[Technical disclosure](SKILLS.md#nursing-technical-disclosure)<br>`$nursing-technical-disclosure`|Separate design details, tested performance and anticipated benefits in a private draft.|

## What writing judgment adds

A useful revision often begins with a measurement question. In a fictional handover survey, 114 nurses responded and 108 contributed to the adjusted analysis. The investigators measured perceived clarity and work confidence at one time point.

**Claim to examine.** Handover training improved patient safety.

**What the data support.** Among the 108 nurses in the adjusted analysis, each one-point higher handover clarity score was associated with a 0.28-point higher work confidence score (95% CI, 0.08 to 0.48).

Adding a hedge to the original claim would still imply that training and safety were measured. Neither was. The next study could compare self-reports with independent observations of information omitted during handover. This preserves the practical question while distinguishing it from the present finding.

Use `$nursing-writing-judgment` to explain that reasoning. For a complete section, start with the appropriate writing skill. For language-only changes, specify the terminology, numbers and conclusions to preserve. When requesting review alone, ask for locations and suggestions without file edits.

## Three workflows you can reproduce

### 1. Trace a claim to its source

Open `examples/01-hospital-practice/source.md` in the complete ZIP. Of 60 responding hospitals, 30 had a program and 12 of those reported providing guidance. The relevant denominator for this claim is 30 hospitals. A patient-level uptake percentage cannot be recovered from these counts.

```text
$nursing-evidence-check
Read only the source and proposed claims in the fictional hospital example.
For each claim, identify the unit of analysis, denominator, source location
and the narrowest wording supported by the record.
```

Compare your reasoning with the supplied evidence card only after your first attempt. The [extraction and export exercise](WORKFLOWS.md#lab1) includes three commands and describes the five exported files.

### 2. Reconcile a survey manuscript

Use `examples/04-cross-sectional-writing/input.md`. Separate 210 submissions, 204 unique respondents, 192 eligible participants and 178 people included in the adjusted model. The number approached is unknown. A planned sample size cannot supply the missing denominator for a response rate.

```text
$nursing-cross-sectional-writing
Draft a brief participant-flow paragraph and one adjusted results sentence.
State which denominator applies to each step and flag what cannot be calculated.
Do not add recruitment details, approvals or tests that the input does not contain.
```

Then use the result audit to trace each number to the table and abstract. A comparison of existing tables is a consistency check. An independent recalculation needs appropriate inputs and a separately implemented calculation.

### 3. Interpret two follow-ups

In the [worked R example](EXAMPLE.md), 80 participants contribute 80 observations at week 4 and 54 at week 8. Report both the number of people and the number of observed follow-up scores when each is relevant.

With week 4 as the reference visit in the supplied model, the group coefficient and the group-by-week-8 interaction together give the adjusted week-8 difference. The interaction alone represents a change in the group difference. [Run the synthetic example and check the output files](WORKFLOWS.md#lab5).

## Installation and first checks

1. Download `nursing-research-skills-v1.1.0.zip` and the adjacent checksum file. GitHub's automatic **Source code** downloads are snapshots of the showcase repository. Choose the named package to install the skills.
2. Verify the ZIP against the published SHA-256. Extract it into a fresh directory. The top folder is `nursing-research-skills`.
3. Copy an entire folder from `skills/` into the user skill location supported by your host. In Codex environments supporting user skills under `~/.agents/skills/`, one example destination is `~/.agents/skills/nursing-writing-judgment/`. Keep the license, references and assets together. Back up any existing installation outside the discovery path before replacing it.
4. For the full suite, install the 24 skill directories side by side. Start a fresh session and check that the expected skill is available. Use a fictional example to check how it behaves. The `$` notation is a chat invocation in hosts that support it.
5. Keep the extracted root for the examples and tests. Store research inputs and generated files separately from the skill directories.

**SHA-256 of the complete ZIP** · 1,186,261 bytes

```text
fb7d13470790e22663fde142e4a4368fa8c7b2cea4d918bc94badc717a692053
```

**Optional tools.** Reading the notes requires no statistical software. Some scripts require Python 3.10 or later. PDF extraction uses `pypdf`, suite checks use `PyYAML`, and the repeated-measures demonstration needs Rscript and `nlme`. Editing native documents and inspecting their rendered output require suitable applications. [Environment and verification instructions](INSTALL.md)

## Validation and limitations

|Check|Scope of the v1.1.0 release|
|---|---|
|Compatibility|24 existing skill identifiers and configurations retained. Existing templates are unchanged.|
|Program tests|152 passed, including 14 new tests. No failures or skips in the release run.|
|Additional command-line scenarios|Six returned normally, five flagged deliberate issues and three rejected invalid input. The scenarios overlap with the tests and are reported separately.|
|Package integrity|562 files. The manifest covers the 561 other files. Use the separate SHA-256 value to verify the entire download.|

The fictional exercises demonstrate the decisions that the skills are intended to support. Earlier behavioral results belong to v1.1.0. These checks cannot establish scientific validity, clinical suitability or compatibility with every host. [Detailed scope](VALIDATION.md)

## Privacy, authorship and permitted use

Use fictional material first. Before processing any research file, check access, consent, storage, logging and external processing rules for the host and its tools. A locally executed script does not guarantee that the surrounding application is offline. Keep manuscripts, reviewer comments, restricted instruments, participant information and identifiable screenshots out of public issues.

Researchers remain responsible for the interpretation, accuracy and reporting of their work. Preparing a submission, transferring files, submitting a manuscript and paying a fee are distinct actions. Each requires appropriate authorization.

The personal non-commercial license covers new material to the extent the rights holders can license it. Without separate written permission, do not modify, republish, rebrand, redistribute, sell or integrate restricted content into commercial products or services. This includes free distribution of an unchanged copy. Prior MIT grants and third-party rights remain in effect.

[License](LICENSE) · [Scope](LICENSE_SCOPE.md) · [Third-party notices](THIRD_PARTY_NOTICES.md) · [Privacy](PRIVACY.md) · [Reporting an issue](CONTRIBUTING.md) · [Version history](CHANGELOG.md) · [中文主页](README.md)
