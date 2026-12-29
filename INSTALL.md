# 安装与验证

## 1　选对包并核对摘要

从[官方记录](https://github.com/David-James97/nursing-research-skills-showcase/releases/tag/v1.1.0)确认版本。请选用带版本号的完整 ZIP 和同名 .zip.sha256 校验文件。完整压缩包的首层目录为 nursing-research-skills，里面应能找到 VERSION.json（包内 `VERSION.json`）、[LICENSE](LICENSE)、skills 和 review。安装包的摘要另放在旁边的 .sha256 文件中。用独立可信来源交叉核对摘要，两个文件来自同一处只能帮助检查一致性。

Windows 在安装包所在文件夹使用 PowerShell。用实际文件名替换示例值。

```powershell
$archive = Get-Item -LiteralPath '.\nursing-research-skills-v1.1.0.zip'
$expected = ((Get-Content -LiteralPath ($archive.FullName + '.sha256') -Raw).Trim() -split '\s+')[0]
$observed = (Get-FileHash -LiteralPath $archive.FullName -Algorithm SHA256).Hash
if ($expected -notmatch '^[a-fA-F0-9]{64}$' -or $observed -ne $expected) { throw '校验失败，暂不安装' }
$observed
```

在新位置解压，不覆盖已有目录。检查根目录、版本和技能名。若只想熟悉用法，直接阅读[使用速查](SKILLS.md)和[虚构例子](READING-DESK.md)。

## 2　单独安装或整套使用

以支持用户级技能目录的 Codex 环境为例，目标为当前用户主目录中的 `.agents/skills`，其他宿主按其实际要求处理。参考 [Agent Skills 官方说明](https://developers.openai.com/codex/skills/)。遇到同名技能先按[升级步骤](INSTALL.md#upgrade)备份，避免同名多份或新旧文件混用。

在已解压的项目根目录运行以下示范，**只复制一个尚未安装的技能**。目标目录应为本人控制的普通目录。别把后续研究材料保存进技能文件夹。

```powershell
$name = 'nursing-writing-judgment'
$source = Get-Item -LiteralPath (Join-Path '.\skills' $name)
$root = Join-Path $HOME '.agents\skills'
if (-not (Test-Path -LiteralPath $root)) { New-Item -ItemType Directory -Path $root | Out-Null }
$destination = Join-Path $root $name
if (Test-Path -LiteralPath $destination) { throw '存在同名技能，请先备份并按升级说明操作' }
Copy-Item -LiteralPath $source.FullName -Destination $destination -Recurse -ErrorAction Stop
Get-Item -LiteralPath (Join-Path $destination 'SKILL.md')
```

需要整套时，将 skills 下 24 个完整子目录作为同级目录安装。保留每个目录里的说明、许可、配置、资源和脚本。不要把所有文件平铺到同一目录。存在自定义副本时先比较版本和授权。

## 3　确认能找到，再确认能完成任务

在新会话中查看入口列表，必要时按宿主说明重新加载。支持显式选择时输入 `$nursing-writing-judgment` 并附上虚构练习（包内 `skills/nursing-writing-judgment/references/practice.md`）。不支持自动发现时，可在许可允许及环境适合的前提下明确指定已安装说明。

能读文件、出现在列表、选择了正确入口、能按要求完成工作是四种不同检查。若仍是旧内容，核查实际加载路径、同名目录、嵌套层级和缓存。不要盲目重复覆盖。

## 4　运行条件与可重复检查

- 只读说明和使用模板不需要安装统计软件。证据脚本在终端仅报告状态、数量和受控类别，详细校验信息使用 --out 保存到受控文件。部分工具要求 Python 3.10 或更高版本。文本证据、问卷练习、图形脚本及结果对账不依赖第三方网络服务。
- 提取 PDF 需要 pypdf（包内 `requirements.txt`），套件审查另需 PyYAML（包内 `requirements-dev.txt`）。在受控环境按需准备依赖。扫描型 PDF 需要另行核实可读性与处理许可。
- 统计演练需要 Rscript，重复测量示例还需要 nlme。演练脚本只处理自己的合成资料。正式统计必须先明确设计、权限和真实软件环境。
- 处理真实 Office 文档、Zotero 库或原生绘图工程需要对应工具。未查看实际渲染前，不声称版式、分页、字体或嵌图已经通过。

以下命令在解压后的包根目录使用。Windows 可把 python 换成 py -3。正式校验应在全新副本进行，演练输出另放工作区。运行单元测试会在项目测试目录创建临时合成文件。

```text
python -B tools/sync_shared.py --check
python -B tools/audit_suite.py
python -B tools/release_guard.py check --root . --manifest review/publication-manifest.json
python -B skills/nursing-questionnaire/scripts/branch_demo.py
python -B skills/nursing-result-audit/scripts/check_results.py --source examples/07-reading-desk/source.csv --display examples/07-reading-desk/display.csv
python -B -m unittest discover -s tests -v
```

结构检查只验证目录、配置、技能内链接及主任务题库。若测试显示 skipped，逐项核对 R、PDF 依赖及文件系统权限，跳过项不计通过。无需为试用开放额外权限。[查看本版验证与限制](VALIDATION.md)。

<a name="upgrade"></a>

# 升级与恢复

从 v1.0.0 升级到 v1.1.0 时，沿用全部 24 个入口和旧表头。请保留个人配置与独立资料。新增的 12 张空表不要求迁移已有数据。可以先用[一条离线命令](PRACTICE.md#search)试运行新脚本。

1. **锁定当前版本。** 以当前安装目录的真实文件为准。记录完整调用名、版本、同名副本以及任意本地改动。不能只看曾下载的压缩包。
2. **备份在发现目录外。** 为本次升级建独立本地目录，复制拟替换的完整技能，核对相对路径、文件数和 SHA-256。保护个人学习资料和自定义配置。存在未确认差异时保留旧件，先查清归属。
3. **核对正式包。** 检查压缩包摘要、解压清单、许可与目标目录。原有 24 个调用名保留。分工见[技能清单](SKILLS.md)，没有同名冲突再安装。独立安装需保留整个技能目录。
4. **分目录替换。** 退出正在写入相关文件的任务。先在独立位置备好新文件并核对，再将原目录完整保存在发现目录外，最后放入新目录。遇到链接、权限异常、文件在核验后被改动等情况先停止。不要在旧文件夹中反复覆盖。
5. **验证行为。** 逐项对照新来源与实际安装目录，核对说明、配置、引用、模板、许可和脚本。新会话用合成题测试，分别确认名称、主任务与安全边界。根目录中的示例留在解压包内即可。
6. **需要恢复时。** 保留升级后产生的新内容。仅将本次替换或新增的目录暂存到发现范围外，再逐项恢复原备份并核对最初摘要。其他技能、研究项目、全局设置不在恢复范围内。发现后续编辑时先单独备份与确认。

原证据记录接口和各统计演示的基本命令保留。旧测试报告按其原版本理解，不能当成本次检查的结论。[安装与验证](INSTALL.md)。
