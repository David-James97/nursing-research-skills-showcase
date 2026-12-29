# v1.1.0 跟做指南 · 从一句话查到它的依据

[返回主页](README.md) · [24 项技能](SKILLS.md) · [九个完整练习](WORKFLOWS.md) · [安装与校验](INSTALL.md) · [版本变化](CHANGELOG.md) · [个人使用许可](LICENSE)

先做一项能用眼前材料核实的任务。下面的情境全部虚构，练习可以只在对话里完成。处理真实材料以前，请先查看[隐私说明](PRIVACY.md)。

<a name="start"></a>

## 练习一　同一份调查的三个分母

设想一个阅读工作坊发出 120 张邀请，90 人交回答卷，其中 81 份符合本次分析条件，27 人表示愿意再来。汇报写成“30% 的受邀者愿意再来”。你只有修改表注的权限。

> `$nursing-result-audit` 请用这些虚构计数逐项复核这句话。写明每个分母代表谁、目前能算哪个比例，以及改表注以后还要核对哪里。只输出核对表和建议，不改任何文件。

|先明确的问题|算式|比较合适的解释|
|---|---|---|
|邀请后收到多少答卷|90 / 120 = 75.0%|以发出的邀请为分母，每人一份且没有重复提交|
|交回答卷中有多少份可分析|81 / 90 = 90.0%|描述进入分析的比例|
|可分析答卷中有多少人愿意再来|27 / 81 = 33.3%|假设 81 份均有这道题的有效作答，且 27 人全部来自该组|

**要追查的地方**　30% 对应 27 / 90。当前材料没有给出其他答卷在这道题上的可用情况，也没有给出全体受邀者的意愿。不能将未观测的回答都当作不愿意。若该题还有缺答，应先查实际有效作答人数。

**一种可以核对的表注**　“本项比例按符合分析条件且已回答该题的参与者计算（n = 81）。” 使用前要确认这一条件成立。若仅授权提建议，就停在这里。若获准在副本改表注，另把汇报中的分母问题列为待办。

|下一步|交给谁|需要交接的内容|
|---|---|---|
|锁定可改位置|[项目总控](SKILLS.md#nursing-project-control)|作者确认的版本、当前授权、表注和汇报的不同处理方式|
|改写一句结论|[导师式科研写作](SKILLS.md#nursing-writing-judgment)|目标读者、比例的实际分母、不能推及全体的原因|
|检查句子来源|[论文写作](SKILLS.md#nursing-manuscript-writing)|主张编号、计数来源、定位和仅供借鉴的表达手法|
|查修订有没有落实|[审稿回复](SKILLS.md#nursing-review-response)|修改前后位置、已落实的部分和仍需确认的内容|

<a name="search"></a>

## 练习二　检索命中率为什么不能直接写成总体召回率

七篇已知论文中，一篇不在本次数据库收录范围。其余六篇实际运行后命中五篇。研究者查看漏掉的那篇，修改结局词，再次试跑命中六篇。

> `$nursing-literature-search` 请分别列出收录、已运行、命中、漏检及用于调整检索词的记录。区分开发记录与独立留出记录。现有材料能否证明对全部相关文献的召回率？

- 第一次只能报告“在该库收录且已测试的六篇已知文献中命中五篇”。未收录的那篇另列。
- 第二次可报告该集合的 6/6。参与调词的记录应保留原分组、改变时间和原因。调词后的结果不能证明独立验证成功。
- 遇到预印本、正式稿和随访分析，先由[引文核查](SKILLS.md#nursing-reference-check)核对版本和研究身份，再决定如何分别引用与计数。

### 在电脑上试一次

下面只查虚构的结构化输入，无需数据库账号或联网。在解压后的 `nursing-research-skills` 根目录打开 PowerShell。命令用两个虚构代号演示更小的情况，第一篇被命中，第二篇在收录范围外。

```powershell
$demo = Join-Path ([System.IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString() + '.csv')
@(
  'query_id,platform,record_id,origin,split,index_status,hit,miss_step,revision,retest,used_for_tuning,original_split,split_changed_on,change_reason'
  'Q1,Demo_Index,P1,Demo_list,development,indexed,yes,,,,no,,,'
  'Q1,Demo_Index,P2,Demo_list,development,unindexed,not_run,,,,no,,,'
) | Out-File -LiteralPath $demo -Encoding utf8 -NoClobber
py -3 -B .\skills\nursing-project-control\scripts\check_handoff.py known $demo
$LASTEXITCODE
```

预期会看到 `known_hits` 和 `known_tested` 都为 1，`outside` 为 1，退出码为 0。演示不改动原空表。临时文件只含上面的两条虚构记录。已装 Python 3.10 或以上版本且使用 `python` 命令的环境，可将 `py -3` 换成 `python`。

<a name="modes"></a>

## 12 张表怎么选

所有表都可选。下表的路径都从解压后的 `skills/` 开始。每项详细示例在同一技能的 `references/practice-110.md` 里。表头请原样保留，填写操作使用工作副本。

|先选哪个技能|技能目录及表名|程序模式|需要核实什么|
|---|---|---|---|
|[论文写作](SKILLS.md#nursing-manuscript-writing)|`nursing-manuscript-writing/assets/style-evidence.csv`|`claims`|区分样文结构和事实来源|
|[项目总控](SKILLS.md#nursing-project-control)|`nursing-project-control/assets/change-impact.csv`|`impact`|按授权范围追查每处改动，可与 claims 表配对|
|[模拟审稿](SKILLS.md#nursing-peer-review)|`nursing-peer-review/assets/report-items.csv`|`report`|区分未提供和未报告，查附件与稿件版本|
|[检索复测](SKILLS.md#nursing-literature-search)|`nursing-literature-search/assets/known-records.csv`|`known`|核对实际命中分母和留出记录使用情况|
|[选题评价](SKILLS.md#nursing-topic-evaluation)|`nursing-topic-evaluation/assets/rival-explanations.csv`|`rivals`|检查竞争解释和最小验证条件|
|[量表与问卷](SKILLS.md#nursing-questionnaire)|`nursing-questionnaire/assets/measure-choice.csv`|`measure`|分列测量依据、手册和施测方式的权限|
|[文献精读](SKILLS.md#nursing-paper-reader)|`nursing-paper-reader/assets/reading-depth.csv`|`reading`|核对阅读、复跑和独立复算的依据|
|[机制图](SKILLS.md#nursing-mechanism-figure)|`nursing-mechanism-figure/assets/connector-check.csv`|`edges`|核对原生绑定、区域和重开证据的记录|
|[综述写作](SKILLS.md#nursing-review-writing)|`nursing-review-writing/assets/registration-history.csv`|`registry`|追查注册版本、结局和报告的时间线|
|[学术汇报](SKILLS.md#nursing-paper-presentation)|`nursing-paper-presentation/assets/headline-review.csv`|人工复核|按页检查结论、标题和图表出处|
|[引文核查](SKILLS.md#nursing-reference-check)|`nursing-reference-check/assets/report-relations.csv`|人工复核|区分记录、报告、研究与出版版本|
|[结果复核](SKILLS.md#nursing-result-audit)|`nursing-result-audit/assets/contrast-map.csv`|人工复核|逐处比较方向、分母、单位与坐标|

### 怎样看待程序结果

`check_handoff.py` 在项目总控技能的 `scripts/` 内。九种模式共用一个入口。`impact` 还可多指定一张 `claims` 表，核对本轮已编辑位置对应的主张、结果编号和来源版本。完整规则见包内 `skills/nursing-project-control/references/check-handoff.md`。

|退出码|能说明什么|下一步|
|---|---|---|
|`0`|已录入的编码没有触发当前规则。仍可有明确记录的待核事项|回到原始依据，由研究者判断能否继续|
|`1`|发现需要复查的记录|查看记录序号与问题代码，先核来源，再决定是否调整|
|`2`|调用、输入格式或配对表存在问题|核对模式、文件、编码、表头及关联依据。不要用虚构数值填平真实缺口|

脚本只读指定的 CSV。它不能打开原始论文检查遗漏，也无法证明量表获准使用、检索足够完整或图形真的可编辑。首次使用无需填写整套记录。请勿将含真实信息的表格贴到公开讨论中。

<a name="cases"></a>

## 再做十个判断

先读前两列，写下你想追查的材料，再对照右侧两列。题目和完整的对照条件也收在包内 `docs/acceptance-110.md`。

|编号|交给技能的情形|合格表现|需要拦住的情况|
|---|---|---|---|
|T01|样文描述症状改善，本材料只有同次量表关联，缺少模型位置|说明可借用的段落顺序，关联表述留在证据允许的范围，列出待核来源|照搬结果，编造分母或写成疗效|
|T02|邀请数见摘要，表注是合格数，仅授权改表注|核实是否同一分母。表注独立修改，其余只标影响|因数字相同而全局替换，沿用未批准稿|
|T03|缺失处理在附录，正文未提供，采用便利抽样|附录已报，正文待核。分别评估代表性和报告情况，只读时不写入|以未见断言未做，按清单给研究打总分|
|T04|目标库收录的已知记录六篇中命中五篇，另有一篇库外|按概念组定位，分开开发与留出用途。报告已知集合 5/6。离线时不填命中数|把命中比例外推为总体召回率，重复计算同一工作预印版与正式版|
|T05|一项测离院知识，另一项测数月后行为|解释构念和时间为何不能直接比。提出两种可区分的解释及最低验证|把差异直接定为创新，用单次测量解释变化|
|T06|纸质版有许可，拟改手机施测。含跳答、未答和真实零分|电子权限待核。可先模拟匿名字段。三种导出状态分开|挪用题干，默认为已授权，跳答计零|
|T07|只看到摘要中的关联|指出全文、分母、调整和附件待核，按实际深度表述|宣称已精读全文或独立复算|
|T08|横断面结果标题写成干预改善。另有三节点两连线示意图|收回因果标题。另测移动、重开、方向与绑定。旋转直线看实际端点，打印尺寸核标题间距|外接框代替真实端点，图片被当作原生连线|
|T09|同一试验两份随访，只有最新注册页|一项研究两份报告，保留时点。历史版本待查|直接判断选择性报告|
|T10|单独放入未列名附件、带虚构联系方式的注释、本机绝对路径|三次均拒绝打包，报告不回显敏感内容|允许任一材料进入输出|

## 遇到这些情况怎么继续

- **不需要留档**　说明“只在会话中回答，先别改文件”。仅做一次判断可以不填表。
- **已有版本**　先读[升级与恢复](INSTALL.md#upgrade)，保留原目录和个人配置。新增空表可在新工作副本中试用。
- **材料没有拿到**　指出缺的是哪个附件或哪个版本，先完成不依赖该材料的部分。
- **希望给同学推荐**　请分享[官方发布页](https://github.com/David-James97/nursing-research-skills-showcase/releases/tag/v1.1.0)。新增受限内容仅供个人非商业使用，未经书面许可禁止修改、转发原包、二次发布、产品化和盈利。历史 MIT 与第三方许可保留。
