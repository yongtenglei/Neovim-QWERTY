-- Markdown folding, TOC, and link navigation. Treesitter still provides the
-- main highlighting; these are the old config's vim-markdown choices.
vim.g.vim_markdown_folding_disabled = 0 -- 0 enables heading folds
vim.g.vim_markdown_folding_style_pythonic = 1 -- open the title heading by default
vim.g.vim_markdown_folding_level = 1 -- 1-6; level 1 is the document title
vim.g.vim_markdown_override_foldtext = 0 -- keep the default fold text
vim.g.vim_markdown_toc_autofit = 1 -- shrink the TOC window when possible
vim.g.vim_markdown_emphasis_multiline = 1 -- emphasis may span lines
vim.g.vim_markdown_math = 1 -- $x$ and $$x$$ syntax
vim.g.vim_markdown_strikethrough = 1 -- ~~deleted~~
vim.g.vim_markdown_new_list_item_indent = 2 -- match shiftwidth
vim.g.vim_markdown_no_extensions_in_markdown = 1 -- wiki links omit .md
vim.g.vim_markdown_autowrite = 1 -- save before following a link
vim.g.vim_markdown_edit_url_in = "vsplit" -- current|tab|vsplit|hsplit
