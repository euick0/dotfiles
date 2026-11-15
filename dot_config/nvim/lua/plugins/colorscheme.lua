-- Ghostty draws colored wavy underlines natively
local function spell(color)
	return { fg = "NONE", sp = color, undercurl = true }
end

return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		opts = {
			-- match tmux (catppuccin mocha) and ghostty (Catppuccin Mocha)
			flavour = "mocha",
			-- paint catppuccin's own background instead of the terminal's
			transparent_background = false,
			custom_highlights = function(colors)
				-- VS Code-style spell checking: keep the text color, only add a wavy underline
				return {
					SpellBad = spell(colors.blue),
					SpellCap = spell(colors.overlay0),
					SpellRare = spell(colors.overlay0),
					SpellLocal = spell(colors.overlay0),
					-- keep snacks terminals (Claude Code) on the normal background when unfocused
					SnacksNormalNC = { link = "Normal" },
				}
			end,
		},
	},
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "catppuccin-mocha",
		},
	},
}
