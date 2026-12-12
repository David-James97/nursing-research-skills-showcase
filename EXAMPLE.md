# Two follow-ups, one question / 两次随访，一个问题

[Home / 主页](README.md) · [R script / R 代码](repeated_measures_synthetic_demo.R) · [Complete source / 源码包](nursing-research-skills-v0.7.0.zip)

**How does the mean score differ between groups at week 8 after adjustment for baseline?** The script generates two groups of 40 fictional participants. Everyone returns at week 4 and 54 return at week 8. There are 134 observed follow-up scores from 80 people.

With week 4 as the reference visit, add the group coefficient and the group-by-week-8 interaction to recover the week-8 difference. The interaction alone describes how the difference changed between visits.

**以下是原发布包中的合成教学材料与历史运行记录。** 文中相对路径均在完整源码包中。所有分数均为虚构，只用于教学。

## 教学场景

本例为虚构护理教学活动，不含真实参与者、量表、研究数据或机构材料。分数只用来演示方法，无诊断或临床重要性阈值。以下是教学设定，不是已经实施的真实试验方案。

## A. 目标与测量安排

[A1] 80条合成对象记录在基线后随机分配到两个虚构学习活动，各40条，按原分配组比较。基线分数完整；计划在第4周与第8周各测一次连续任务分数，较高分数表示本虚构任务表现较高。两个随访时点作为分类变量，不预设线性时间趋势。

[A2] 主要问题是：在这些随机对象对应的目标人群中，第8周组1相对组0的平均分数差是多少？以基线分数作调整，时间和组别均值关系可不同。唯一主要对比预先确定为第8周组间差；组别×时间交互系数本身表示两次随访组差的差，不直接等于末次组间差。

[A3] 第4周全部观察到，第8周有部分缺失。合成缺失生成只使用已经观测到的组别、基线或第4周分数，不利用未观测的第8周分数，因此生成机制已知。真实研究的MAR假设（给定已观测历史后，缺失不再依赖未观测结局）不能由失访比例、基线比较或模型收敛证明。

[A4] 本例没有设置死亡、换组、救援治疗、干预停止等随机后事件，也没有全部随访缺失的对象。遇到这些情况须重新明确目标结局与事件处理；不能把它们全部编码为同一种普通缺失后套用本例。

## B. 分析和数据交接

[B1] 仅用本包脚本新生成数据。每个对象保留两条计划随访行，字段包括对象ID、原组、基线、访次、分数、是否观察到和模拟缺失标记。不能把计划行数当样本人数，也不能按行号猜测同一对象；先核对ID×访次唯一性、访次顺序、组别与基线跨行一致。

[B2] 主模型为高斯重复测量GLS，ML拟合，两时点非结构化协方差，允许两时点方差不同。模型没有随机截距。固定部分为 `score ~ visit * (assigned_group + baseline_c)`，基线中心为全体对象均值；只用实际有值的结局行拟合，保留缺失行用于追踪。第4周结局属于重复结局的一部分，不另把它加入主模型普通协变量。

[B3] 同一目标、同一对象和观测行、同一均值模型下，另拟合复合对称CS协方差模型。在只有两时点的本例中，额外约束主要是两时点方差相同。比较结果用于协方差假设敏感性；两个模型都依赖MAR，结果相近不证明MNAR（缺失仍依赖未观测结局）下稳健。

[B4] 区间采用预先指定的正态Wald近似，标准误保留本机nlme默认的ML协方差尺度修正。该修正中的N为观测行数，不是独立对象人数；不把它称为精确小样本推断、Kenward–Roger或Satterthwaite校正。模型人数与观测行数分开报告。

[B5] 正式MNAR敏感性尚未在本例实现。真实任务需围绕同一估计目标明确要改变的缺失假设、合理偏移范围与依据，再选择和核验合适方法。不能把完整病例比较、LOCF、填零或本例的CS比较改名为已经完成的MNAR分析。

## C. 本轮任务授权与状态

[C1] 可以运行生成器并在新的本地目录保存输出，也可以只审查给定材料。运行、数值复核、图形查看和作者确认分别报告；计划或代码不能写成已经完成的真实分析。

[C2] 脚本只接收输出位置与随机种子，不接受真实输入数据。两次随访、首访完整、末次单调缺失是已验证的脚本范围，不是GLS方法的理论上限。多时点、间歇缺失、多层结构和正式MNAR推断需要单独设计与验证。

[C3] 需要论文文字时，从实际输出读取组别与时点人数、唯一对象数、观测行数、第8周对比及区间，并定位到输出表。短中文解释配必要英文术语即可；不能将合成结果写成实际护理效果、工具有效性或已实施伦理/注册。


## 参考结果 · seed 1707

本页仅为合成教学例的运行摘要。2026-11-04实际执行 `repeated_measures_synthetic_demo.R --seed 1707`，R 4.6.1、nlme 3.1.170，示例版本 `repeated-measures-demo-1`。运行摘要状态为 `completed`；完整原始日志、会话环境和渲染文件保留在本地，不进入公开包。

## 人数与观察记录

| 原分组 | 分配人数 | 第4周观察人数 | 第8周观察人数 | 第8周缺失人数 |
|---|---:|---:|---:|---:|
| 0 | 40 | 40 | 30 | 10 |
| 1 | 40 | 40 | 24 | 16 |

来源：`sample-flow.csv`。两组基线也均为40人且无缺失。共80名独立对象、160个计划随访行，模型使用134条已观察结局记录；26人的第8周结局缺失。基线作为协变量，不另计入134条随访结局。

## 第8周组1减组0的调整均值差

| 模型 | 均值差 | 标准误 | 95%区间 | 双侧P |
|---|---:|---:|---:|---:|
| 非结构化协方差，ML | 4.122082 | 1.334674 | 1.506168至6.737996 | 0.002012 |
| 等方差复合对称，ML | 4.029214 | 1.171497 | 1.733121至6.325307 | 0.000583 |

来源：`primary-comparison.csv`中 `unstructured_ml` 与 `compound_symmetry_ml` 两行，数字在此四舍五入。主要对比为 `assigned_group + visitweek8:assigned_group`。结果台账 `model_n=80` 指不同对象数，不能写成134名参与者。

固定公式为 `score ~ visit * (assigned_group + baseline_c)`。区间方法为 `normal_Wald_nlme_ML_scaled_vcov`：使用nlme默认ML系数协方差，保留134/(134−6)=1.046875的尺度修正，再计算正态Wald近似区间及P值；不是未经修正的ML标准误，也不是精确小样本推断。

## 能如何表述

在这个虚构评分的合成样本中，主模型估计第8周组1较组0高4.12分（95%近似区间1.51至6.74）；等方差复合对称模型估计为4.03分。两模型在这个例子中接近，但仅比较协方差假设；两者仍依赖MAR及相应均值模型，未开展MNAR敏感性分析。这里的分数没有真实量表或临床重要差异阈值，不能据此宣称护理干预临床有效。

简短英文对应：*In this synthetic example, the adjusted week-8 mean difference was 4.12 points (approximate 95% CI, 1.51 to 6.74). Both covariance models relied on MAR; sensitivity to MNAR was not evaluated.*

诊断PDF的两页已实际渲染查看，标签可读、没有裁切。图形目视检查不能证明正态性、MAR或模型设定成立；脚本仍保留 `diagnostic_status=plots_require_review`，每次新运行应自行核对。完整验证范围 (`../../review/v0.7.0-validation.md`)与方法说明 (`../../skills/nursing-statistics/references/repeated-measures-demo.md`)进一步解释独立核对和限制。
