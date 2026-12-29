# 第三方依赖与方法来源

v1.1.0 延续旧许可边界。新增的操作示例、空表和核查程序独立编写。配套检索、清单、选题、绘图和文档转换工具各自安装。本包不包含它们的脚本、完整指南条目或第三方运行环境。

v1.0.0 以 v0.7.0 作为历史基础。新条款不排除旧版及第三方权利。逐文件核对方法见[适用范围](LICENSE_SCOPE.md)。

## v0.2.0 的 Nature 能力来源

公开学习基线为 [Yuan1z0825/nature-skills 的固定提交](https://github.com/Yuan1z0825/nature-skills/tree/07009f91f99c7108519e7657885f1a89d91099d5)，逐项去向见 能力映射（包内 `docs/nature-to-nursing.md`）。根仓库许可证为 Apache-2.0；为来源核查保留 原许可证副本（包内 `licenses/Nature-Apache-2.0.txt`）。nature-downloader 与 nature-image2ppt 子包带有 MIT 许可证，分别保留 downloader 声明（包内 `licenses/Nature-downloader-MIT.txt`） 和 image2ppt 声明（包内 `licenses/Nature-image2ppt-MIT.txt`）。其他包如 experiment-log、literature-pipeline、proposal-writer 的 frontmatter 另有 MIT 声明，不能将根许可证推断为每个子包的唯一许可。

本版以能力和方法问题为参考，独立编写护理指令、模板、合成教学材料和辅助代码；未捆绑 Nature 上游脚本、图片或原文手册。截至 v0.7.0 的历史原创文件适用 [原 MIT 许可](LICENSE)，保留的第三方许可证文本仅说明其原来源，不改变第三方权利。未来若引入上游实际代码或正文，应逐文件保留其适用许可、版权与修改标记，不得以本项目新条款覆盖它们。

本项目不代表 Nature 或 Springer Nature，不含认证或背书。方法网站只链接并概述适用范围，不分发受限量表条目、论文全文或第三方学校模板。

## 本项目依赖与公开方法

继承部分的版权与 MIT 声明保留。新版新增的原创规则、模板、代码及示例依照 [个人非商业使用条款](LICENSE)。依赖包和外部文档仍适用各自许可证；本项目不改变其归属。

| 来源 | 用途 | 分发情况 |
|---|---|---|
| [Python](https://www.python.org/) | 标准库CLI、哈希、CSV、unittest | 不分发解释器 |
| [pypdf](https://github.com/py-pdf/pypdf) | 可选PDF提取依赖；该项目使用BSD-3-Clause许可证 | requirements声明，不捆绑依赖源码 |
| [pypdf文字提取文档](https://pypdf.readthedocs.io/en/stable/user/extract-text.html) | 理解文字提取与扫描件的能力边界 | 仅链接 |
| [Agent Skills规范](https://agentskills.io/specification) | SKILL.md格式与资源组织 | 采用格式，不复制示例正文 |
| [JBI官方工具页](https://jbi.global/critical-appraisal-tools) | 工具类型、版本和方法学来源入口 | 不分发工具条目、译本或论文全文 |
| [STROBE](https://www.strobe-statement.org/) | 横断面等观察性研究的报告完整性参考 | 仅链接；不当作质量评分，不复制完整清单 |
| [PRISMA](https://www.prisma-statement.org/) | 综述报告规范与适用扩展的官方入口 | 仅链接；不补造未执行的筛选或检索记录 |

上述网页核查日期为2026-10-30。JBI官网列有修订工具；需要正式评价时应结合研究设计、评价目的和所用版本重新核查，不能由本技能替代评价过程。

案例全部为AI辅助编写的原创合成教学材料，不对应真实参与者、医院、文章或DOI。不存在对既有研究效果或工具性能的实证声称。各写作Skill的references目录记录更具体的方法来源与适用边界。

用户自己的文献仅在其授权的环境处理；是否传至模型服务取决于宿主设置，不能因为辅助脚本离线就声称宿主本地运行。仓库不分发私人学习总结、未发表稿件、导师项目、真实研究数据或此前为科研生成的AI图文。SVG示例为本项目新写的合成教学关系图，代码使用Python标准库生成，无第三方图标或图像资源。

新增公开方法入口与核查日期见各技能 references 及 护理共同判断（包内 `shared/clinical-research.md`），包括 EQUATOR、COSMIN、ICMJE、PRISMA-S、WIPO 等；它们的适用性与当前版本须在实际任务中核实。新增R教学示例使用R自带包，不分发R解释器。维护者结构审计使用PyYAML（MIT），以 requirements-dev.txt 声明而不捆绑依赖源码。
