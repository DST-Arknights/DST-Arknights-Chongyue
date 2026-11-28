# 重岳项目协作约定

## 共享规范与依赖

- 通用 DST 开发规范与工作流按需遵循 `DST-Arknights-AICoding` 的对应 skill；本文件只记录重岳项目特有约定。
- 本项目依赖 `DST-Arknights-Nexus`（源枢）；保持 `modinfo.lua` 依赖键和源枢运行时 API 契约，不在本项目复制源枢实现或写入本机路径。

## 入口与玩法范围

- `modmain.lua` 是运行时入口，负责 Prefab、语言、语音、配置和模块注册。
- `modmain/chongyue_tuning.lua`、`chongyue_talent.lua`、`chongyue_skill.lua`、`chongyue_sg.lua`、`chongyue_damage.lua`、`chongyue_recipes.lua` 和 `chongyue_ui.lua` 分别承载数值、天赋、技能、状态图、伤害、配方和 UI。
- `scripts/components/chongyue_qzbs.lua` 与 `chongyue_qzbs_replica.lua` 是重岳 QZBS 系统的主从端组件；修改同步字段或接口时需同时检查两端。
- `scripts/prefabs/`、`scripts/widgets/`、`scripts/speech_chongyue.lua` 和 `languages/` 分别维护角色/特效 Prefab、UI、语音台词和双语文本。

## 资源、文案与发布

- 运行时资源位于 `anim/`、`images/`、`sound/` 和 `bigportraits/`；新动画与纹理直接编辑原生格式并输出 `anim/*.zip` / `images/`，临时处理放 `temp/`（不再维护额外的 `animSource/`、`imageSource/` 与 `SCML`）。
- `languages/chongyue_chinese_s.po`、`chongyue_english.po` 与 `chongyue_voice.lua` 保持角色、技能、天赋和配置文案的中英文对应，脚本引用与实际资源名一致。
- 发布入口为 `tools/publish.ps1`（委托源枢统一发布流程）；Agent 执行发布时在 `temp/` 编写 UTF-8 双语摘要，通过 `-Bump <patch|minor|major> -ChangelogFile <路径>` 执行（先 `-DryRun`）。

## 项目专属检查

- 调整技能、天赋或 QZBS 时，检查主从端组件、状态图、UI、配方注册、资源注册与双语 PO 是否同步。
