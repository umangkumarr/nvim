return {
  "rebelot/kanagawa.nvim",
  priority = 1000,
  config = function()
    local palette = require("kanagawa.colors").setup({ theme = "dragon" }).palette

    require("kanagawa").setup({
      theme = "dragon",
      transparent = true,
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none",
            },
          },
        },
      },
      overrides = function(colors)
        return {
          NormalFloat = { bg = "none" },
          FloatBorder = { bg = "none" },
          FloatTitle = { bg = "none" },
          NormalDark = { bg = "none" },
          LazyNormal = { bg = "none" },
          MasonNormal = { bg = "none" },

          -- treesitter (picked from catppuccin styling)
          ["@function"] = { fg = palette.carpYellow, bold = true },
          ["@function.call"] = { fg = palette.carpYellow },
          ["@function.method"] = { fg = palette.carpYellow, bold = true },
          ["@function.method.call"] = { fg = palette.carpYellow },
          ["@type"] = { fg = palette.waveAqua2, bold = true },
          ["@type.definition"] = { fg = palette.waveAqua2, bold = true },
          ["@variable"] = { fg = palette.fujiWhite },
          ["@variable.parameter"] = { fg = palette.oniViolet2, italic = true },
          ["@variable.member"] = { fg = palette.springViolet1 },
          ["@keyword"] = { fg = palette.oniViolet, bold = true },
          ["@keyword.return"] = { fg = palette.peachRed, bold = true },
          ["@keyword.function"] = { fg = palette.oniViolet, bold = true },
          ["@keyword.import"] = { fg = palette.oniViolet, italic = true },
          ["@keyword.modifier"] = { fg = palette.oniViolet, italic = true },
          ["@string"] = { fg = palette.springGreen },
          ["@number"] = { fg = palette.sakuraPink },
          ["@boolean"] = { fg = palette.surimiOrange, bold = true },
          ["@constant"] = { fg = palette.surimiOrange },
          ["@operator"] = { fg = palette.boatYellow2 },
          ["@punctuation.bracket"] = { fg = palette.springViolet2 },
          ["@punctuation.delimiter"] = { fg = palette.springViolet2 },
          ["@comment"] = { fg = palette.fujiGray, italic = true },
          ["@module"] = { fg = palette.waveBlue2 },
          ["@property"] = { fg = palette.springViolet1 },

          -- LSP semantic tokens
          ["@lsp.type.namespace"] = { fg = palette.waveBlue2 },
          ["@lsp.type.type"] = { fg = palette.waveAqua2, bold = true },
          ["@lsp.type.struct"] = { fg = palette.waveAqua2, bold = true },
          ["@lsp.type.interface"] = { fg = palette.waveAqua1, italic = true, bold = true },
          ["@lsp.type.function"] = { fg = palette.carpYellow, bold = true },
          ["@lsp.type.method"] = { fg = palette.carpYellow },
          ["@lsp.type.parameter"] = { fg = palette.oniViolet2, italic = true },
          ["@lsp.type.variable"] = { fg = palette.fujiWhite },
          ["@lsp.type.property"] = { fg = palette.springViolet1 },
          ["@lsp.type.enumMember"] = { fg = palette.surimiOrange, bold = true },
          ["@lsp.type.keyword"] = { fg = palette.oniViolet, bold = true },
          ["@lsp.mod.readonly"] = { bold = true },
          ["@lsp.mod.defaultLibrary"] = { italic = true },
          ["@lsp.typemod.function.defaultLibrary"] = { fg = palette.springBlue, bold = true },
        }
      end,
    })
    vim.cmd.colorscheme("kanagawa-dragon")
  end,
}
