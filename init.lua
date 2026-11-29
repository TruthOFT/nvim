local git_tools = [[C:\Program Files\Git\mingw64\bin]]
local qt_tools = [[G:\Qt\Tools\mingw1310_64\bin]]
vim.env.PATH = qt_tools .. ";" .. git_tools .. ";" .. vim.env.PATH

vim.env.NOTE_MANUAL_MINGW_BIN = qt_tools
local config_dir = vim.fn.stdpath("config")
vim.env.CC = vim.fs.joinpath(config_dir, "lua", "config", "tree-sitter-gcc.cmd")
vim.env.CXX = vim.fs.joinpath(config_dir, "lua", "config", "tree-sitter-g++.cmd")
vim.opt.linespace = 2
vim.g.loaded_matchparen = 1
require("config.config")
require("config.keymaps")
require("config.lazy")
require("config.gitcommit")
