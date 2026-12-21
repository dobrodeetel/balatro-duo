-- Balatro Duo under Steamodded. Only Steamodded loads this file: the mod itself is
-- Lovely patches (lovely.toml, duo.lua), the same with or without Steamodded. This
-- gives it a proper entry in Steamodded's Mods list: name, description in the game's
-- language, and a button to the CO-OP menu. Turning the mod off there turns off all of it.
local mod = SMODS.current_mod
local function L(k) return DUO_L and DUO_L(k) or k end

mod.process_loc_text = function()
  G.localization.descriptions.Mod = G.localization.descriptions.Mod or {}
  local b = L('menu_button')
  G.localization.descriptions.Mod.BalatroDuo = {
    name = 'Balatro Duo',
    text = {L('mod_desc_1'), L('mod_desc_2'), string.format(L('mod_desc_3'), '{C:attention}' .. b .. '{}')},
  }
end

mod.config_tab = function()
  return {n = G.UIT.ROOT, config = {align = 'cm', padding = 0.2, colour = G.C.BLACK, r = 0.1, minw = 6, minh = 3}, nodes = {
    {n = G.UIT.R, config = {align = 'cm', padding = 0.1}, nodes = {
      UIBox_button({label = {string.format(L('mod_open'), L('menu_button'))}, button = 'duo_menu', minw = 5, minh = 0.8,
        colour = G.C.BLUE, scale = 0.5}),
    }},
  }}
end
