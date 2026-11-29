--一键GLOBAL，其他地方就不用写了
GLOBAL.setmetatable(env, { __index = function(t, k) return GLOBAL.rawget(GLOBAL, k) end })

assert(ARK_ITEM_PACKAGE_LOADED, "请安装前置模组：源枢 (Arknights: Nexus)\n please install the prerequisite mod: Arknights: Nexus\n[https://steamcommunity.com/sharedfiles/filedetails/?id=3677284770]")
if ArkTargeting == nil then
  print("[Chongyue] 请升级源枢以启用技能索敌。 Update Arknights: Nexus to enable skill targeting.")
end
--ww
PrefabFiles = {
  "chongyue",
  "chongyue_none",
  "chongyue_fx",
}
--动画，资料引入
Assets = {
  Asset("ATLAS", "images/saveslot_portraits/chongyue.xml"),

  Asset("ATLAS", "images/selectscreen_portraits/chongyue.xml"),

  Asset("ATLAS", "images/selectscreen_portraits/chongyue_silho.xml"),

  Asset("ATLAS", "bigportraits/chongyue.xml"),

  Asset("ATLAS", "images/avatars/avatar_chongyue.xml"),

  Asset("ATLAS", "images/avatars/avatar_ghost_chongyue.xml"),

  Asset("ATLAS", "images/avatars/self_inspect_chongyue.xml"),

  Asset("ATLAS", "images/names_chongyue.xml"),

  Asset("ATLAS", "bigportraits/chongyue_none.xml"),

  Asset("SOUNDPACKAGE", "sound/cy_music.fev"),
  Asset("SOUND", "sound/cy_music.fsb"),

  Asset("ANIM", "anim/cyhud.zip"),

  Asset("ATLAS", "images/chongyue_skill.xml"),
}

AddMinimapAtlas("images/map_icons/chongyue.xml") --人物小地图显示

AddReplicableComponent("chongyue_qzbs")

modimport("modmain/chongyue_tuning")

ArkLogger:DeclareLogger('INFO', 'chongyue')
local textLanguage = RegisterPOFile(GetModConfigData("language"), {
    zh = "languages/chongyue_chinese_s.po",
    en = "languages/chongyue_english.po",
})
if textLanguage == "zh" then
  local speech = require("speech_chongyue")
  STRINGS.CHARACTERS.CHONGYUE = MergeMaps(STRINGS.CHARACTERS.CHONGYUE or {}, speech)
end

AddModCharacter("chongyue", "MALE") --人物性别定义

modimport("modmain/chongyue_damage.lua")
modimport("modmain/chongyue_sg.lua")
modimport("modmain/chongyue_ui.lua")
modimport("modmain/chongyue_recipes.lua")
modimport("modmain/chongyue_skill.lua")
modimport("modmain/chongyue_talent.lua")

DefineNetState("chongyue_qzbs", {
  max = "float:classified",
  current = "float:classified",
})

RegisterVoice("chongyue", "languages/chongyue_voice", { voice_lang = TUNING.CHONGYUE.VOICE_LANG })

