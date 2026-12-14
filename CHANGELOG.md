# 版本更新记录

## v2.2.5 (2026-12-14)

- 修复重岳的技能语音与技能音效不受游戏“音效”音量滑块与暂停静音控制的问题，并优化音频包体积。
---
- Fixed Chongyue's skill voices and skill sound effects ignoring the in-game SFX volume slider and pause muting, and reduced sound bank size.

## v2.2.4 (2026-11-29)

- 修复二技能的标记、浮空和范围伤害，以及三技能的范围伤害和延迟追击误伤友军的问题。
---
- Fixed allies being marked, launched, or damaged by Skill 2, or hit by Skill 3's area damage and delayed follow-up strikes.

## v2.2.3 (2026-11-28)

- 修复连续施放技能时语音可能漏播的问题，并修正联机时空手攻击的动画。
- 修复一技能强化层数的读档恢复，以及上一次攻击误耗下一次技能次数的问题。
- 二技能对已有「止戈」标记的目标结算完整追加伤害，结束时恢复施放前的操作和无敌状态。
- 修复三技能空挥误触发或消耗次数的问题，以及自动追击、范围提示和层数光效异常。
- 修复百式读档、饥饿衰减和幽灵状态下的显示，修正天赋击杀回能判定，并更新精英化解锁提示。
---
- Fixed skill voice lines sometimes going silent during consecutive casts and corrected unarmed attack animations in multiplayer.
- Fixed Skill 1 charge stacks after loading a save and earlier attacks consuming the next skill use.
- Skill 2 now applies its full bonus damage to targets already marked by An End to War and restores pre-cast controls and invincibility when it ends.
- Fixed missed attacks incorrectly triggering or consuming Skill 3, as well as issues with its automatic follow-up attacks, range indicator, and stack visuals.
- Fixed QZBS restoration after loading, hunger-based drain, and ghost-mode display, corrected talent-based skill recharge on kills, and updated Elite promotion hints.

## v2.2.2 (2026-10-24)

- QZBS 现在每次只充能 1 点；每次有效恢复至少消耗 1 点 supply，supply 不足 1 点或 QZBS 已满时不充能且不消耗；保留技能优先与 QZBS 损失暂停行为。
- 修复 Chongyue 在 Nexus 2.12.1 下生成时崩溃的问题；QZBS 的 supply 充能现在排在默认技能处理器之后，仅消耗剩余 supply。
- 两个模组描述中均显示当前版本号。
- 依赖迁移至 Arknights Nexus。
---
- QZBS now recharges 1 point at a time; each positive recovery costs at least 1 supply, with no recharge when under 1 supply remains or when QZBS is full; skill-first charging and QZBS loss-pause behavior are preserved.
- Fixed a spawn crash for Chongyue with Nexus 2.12.1; QZBS supply charging now runs after the default skill handler and consumes only remaining supply.
- The current version is now shown in both mod descriptions.
- Migrated the dependency to Arknights Nexus.

## v2.2.1 (2026-10-01)

- 无用户可见改动。
---
- No user-visible changes.

## v2.2.0 (2026-09-11)

- 重构语音注册逻辑，移除旧语音文件并更新语音路径
- 移除 modmain 中的 chongyue_actions 模块导入
- changelog 迁移为中英分组格式（中文在前，英文在后）
- 清理 changelog 中混入的 AI CLI 诊断日志表

---
- Refactored voice registration logic, removed legacy voice files, and updated the voice paths
- Removed the chongyue_actions module import from modmain
- Migrated the changelog to a grouped Chinese-then-English format (Chinese first, English after)
- Cleaned up AI CLI diagnostic log entries that had been mixed into the changelog

## v2.1.2 (2026-08-18)

- 数值平衡调整，技能强度按 3>2>1 排序
- 技能1 伤害倍率下调：2/3/4 → 1.8/2.4/3.0
- 技能2 伤害倍率下调：L1 3.5/4.8 → 3.0/3.4，L2 4.5/6.5 → 3.4/3.8
- 技能3 范围伤害倍率恢复至 4.0，还原精英三终极强度
- 天赋1 属性倍率下调：1.55/1.65 → 1.45/1.55
- 天赋2 skillEnergy 3 → 2，空手攻速 1.5 → 1.4
- 同步更新中英文技能与天赋描述

---

- Rebalanced skill values so strength is ordered skill 3 > 2 > 1
- Skill 1 damageMultiplier reduced: 2/3/4 → 1.8/2.4/3.0
- Skill 2 damage multipliers reduced: L1 3.5/4.8 → 3.0/3.4, L2 4.5/6.5 → 3.4/3.8
- Skill 3 aoeDamageMultiplier restored to 4.0, recovering Elite 3 ultimate strength
- Talent 1 stat multipliers reduced: 1.55/1.65 → 1.45/1.55
- Talent 2 skillEnergy reduced 3 → 2, bare-handed attack speed reduced 1.5 → 1.4
- Synced updated Chinese and English skill/talent descriptions

## v2.1.1 (2026-08-18)

- 将技能和天赋的激活与停用回调迁移至配置接口

---

- Migrated skill and talent activation/deactivation callbacks to the config interface

## v2.1.0 (2026-08-18)

- 重构伤害计算逻辑为内部加算，新增 chongyue_damage 模块
- 使用 SourceModifierList 创建伤害加成加法器，替代原有乘算逻辑
- 更新二技能 AOE 攻击等逻辑以适应新的伤害加成方式
- 修正中英文语言文件中三技能描述的物理伤害倍率，由 180% 调整为 260%

---

- Refactored damage calculation to internal additive stacking via new chongyue_damage module
- Replaced multiplicative logic with additive damage bonuses using SourceModifierList
- Updated Skill 2 AOE attack logic to work with the new additive damage system
- Corrected Skill 3 physical damage multiplier from 180% to 260% in Chinese and English locale files

## v2.0.5 (2026-08-07)

- Added English language support, updated UI text language options | 添加英文语言支持，更新界面文本语言选项

本项目的所有重要变更。

## v2.0.4 (2026-07-28)

- Added publish scripts with version bump and dependency check support | 新增发布脚本，支持版本升级与依赖检查
- Optimized language processing and fixed MergePOFile parameter configuration | 优化语言处理，修复 MergePOFile 参数设置
