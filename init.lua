--                    .                    
--    ##############..... ##############   
--    ##############......##############   
--      ##########..........##########     
--      ##########........##########       
--      ##########.......##########        
--      ##########.....##########..        
--      ##########....##########.....      
--      ##########..##########.........    
--      ##########.#########.............  
--      ################JJJ............    
--      ################.............      
--      ##############.JJJ.JJJJJJJJJJ      
--      ############...JJ...JJ..JJ  JJ     
--      ##########....JJ...JJ..JJ  JJ      
--      ########......JJJ..JJJ JJJ JJJ     
--      ######    .........                
--

local Plug = vim.fn['plug#']

vim.fn['plug#begin']()

Plug('morhetz/gruvbox')
Plug('sheerun/vim-polyglot')
-- Use the fzf plugin from the system package (pacman) when installed
if vim.fn.filereadable('/usr/share/vim/vimfiles/plugin/fzf.vim') == 1 then
  Plug('/usr/share/vim/vimfiles')
else
  Plug('junegunn/fzf', { ['dir'] = '~/.fzf', ['do'] = './install --all' })
end
Plug('junegunn/fzf.vim')
Plug('preservim/nerdtree')
Plug('preservim/nerdcommenter')
Plug('itchyny/lightline.vim')
Plug('ap/vim-buftabline')
Plug('tpope/vim-endwise')
Plug('airblade/vim-gitgutter')
Plug('tpope/vim-fugitive')
Plug('andrewaguiar/wip.vim')
Plug('ryanoasis/vim-devicons')
Plug('elixir-editors/vim-elixir')
Plug('rust-lang/rust.vim')

vim.fn['plug#end']()

vim.cmd('colorscheme gruvbox')

local opt = vim.opt

opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.showmode = false
opt.guicursor = ""
opt.wrap = false
opt.copyindent = true
opt.number = true
opt.shiftround = true
opt.showmatch = true
opt.ignorecase = true
opt.smartcase = true
opt.wildignore = { "*.swp", "*.bak", "*.pyc", "*.class", "**/tmp/**", "node_modules", "_build" }
opt.title = true
opt.visualbell = true
opt.cursorline = true
opt.swapfile = false
opt.iskeyword:append("-")
opt.termguicolors = true
opt.background = "dark"
opt.list = true
opt.listchars = { tab = ">.", trail = ".", extends = "#", nbsp = "." }
opt.mouse = "a"
opt.signcolumn = "yes"
opt.clipboard = "unnamedplus"

vim.g.mapleader = ","
vim.g.loaded_python3_provider = 0
vim.g.loaded_perl_provider = 0
vim.env.FZF_DEFAULT_COMMAND = 'ag --hidden --ignore .git --ignore node_modules --ignore *.log -g ""'

vim.opt.runtimepath:append("/home/andrew/dev/ramos/editors/neovim")
vim.filetype.add({ extension = { rmo = "ramos" } })

-- GDScript (Godot): vim-polyglot replaces Neovim's file type detection and leaves .gd files without one
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.gd",
  command = "set filetype=gdscript",
})

vim.g.lightline = {
  colorscheme = 'gruvbox',
  active = {
    left = {
      { 'mode', 'paste' },
      { 'readonly', 'relativepath', 'modified' }
    }
  }
}

vim.g.fzf_layout = { window = { width = 1, height = 1 } }
vim.g.fzf_colors = {
  fg      = { 'fg', 'Normal' },
  bg      = { 'bg', 'Normal' },
  hl      = { 'fg', 'Comment' },
  ['fg+'] = { 'fg', 'CursorLine', 'CursorColumn', 'Normal' },
  ['bg+'] = { 'bg', 'CursorLine', 'CursorColumn' },
  ['hl+'] = { 'fg', 'Statement' },
  info    = { 'fg', 'PreProc' },
  prompt  = { 'fg', 'Conditional' },
  pointer = { 'fg', 'Exception' },
  marker  = { 'fg', 'Keyword' },
  spinner = { 'fg', 'Label' },
  header  = { 'fg', 'Comment' }
}

-- # KEYMAPPINGS

vim.keymap.set('n', ';', ':')

-- Disable arrow keys
vim.keymap.set('', '<Right>', '<nop>')
vim.keymap.set('', '<Left>', '<nop>')
vim.keymap.set('', '<Up>', '<nop>')
vim.keymap.set('', '<Down>', '<nop>')

-- Buffer navigation
vim.keymap.set('n', '<Tab>', ':bnext<CR>')
vim.keymap.set('n', '<S-Tab>', ':bprev<CR>')

-- Visual line movement
vim.keymap.set('n', 'j', 'gj')
vim.keymap.set('n', 'k', 'gk')

-- Window navigation
vim.keymap.set('n', '<S-Left>', '<C-w>h')
vim.keymap.set('n', '<S-Down>', '<C-w>j')
vim.keymap.set('n', '<S-Up>', '<C-w>k')
vim.keymap.set('n', '<S-Right>', '<C-w>l')

-- File search
vim.keymap.set('n', '<C-p>', ':GFilesOrFiles<CR>')

-- Leader Mappings
vim.keymap.set('n', '<Leader><space>', ':noh<CR>')
vim.keymap.set('n', '<Leader>a', ':Ag ')
vim.keymap.set('n', '<Leader>w', ':execute ":Ag " . expand("<cword>")<CR>')
vim.keymap.set('n', '<Leader>r', ':%s/\\<<C-r><C-w>\\>/')
vim.keymap.set('n', '<Leader>7', ':WIPList<CR>')
vim.keymap.set('n', '<Leader>8', ':WIP<CR>')
vim.keymap.set('n', '<Leader>9', ':WIPRepo<CR>')
vim.keymap.set('n', '<Leader>q', ':bd!<CR>')
vim.keymap.set('n', '<Leader><Leader>', ':NERDTreeToggleSmartly<CR>')
vim.keymap.set('n', '<Leader>.', ':GFilesOrFiles<CR>')
vim.keymap.set('n', '<Leader>g', ':GFiles?<CR>')

-- Copy a reference to the selected lines (@path#L10-20)
vim.keymap.set('x', '<Leader>l', function()
  local first, last = vim.fn.line('v'), vim.fn.line('.')
  if first > last then
    first, last = last, first
  end
  local ref = string.format('@%s#L%d-%d', vim.fn.expand('%:.'), first, last)
  vim.fn.setreg('+', ref)
  print('Copied ' .. ref)
end, { desc = 'Copy reference to selected lines' })

-- Resize
vim.keymap.set('n', '<C-Right>', ':vertical resize +5<CR>')
vim.keymap.set('n', '<C-Left>', ':vertical resize -5<CR>')

-- Auto complete
vim.keymap.set('i', '<Tab>', '<C-n>')

-- # AUTOCOMMANDS
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

local mkdir_group = augroup("Mkdir", { clear = true })
autocmd("BufWritePre", {
  group = mkdir_group,
  callback = function()
    local dir = vim.fn.expand("<afile>:p:h")
    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, "p")
    end
  end
})

local markdown_group = augroup("MarkdownWrap", { clear = true })
autocmd("FileType", {
  group = markdown_group,
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end
})

vim.cmd[[
function! s:NERDTreeToggleSmartly() abort
  if exists("g:NERDTree") && g:NERDTree.IsOpen()
    " The last window can't be closed (nvim .), so open an empty one first
    if winnr('$') == 1
      vnew
    endif
    execute ":NERDTreeClose"
  else
    " NERDTreeFind fails when the buffer is not a file on disk (terminal, :Git, new file)
    if !filereadable(expand('%:p'))
      execute ":NERDTree"
    else
      execute ":NERDTreeFind"
    endif
  endif
endfunction

command! -nargs=* NERDTreeToggleSmartly call s:NERDTreeToggleSmartly()
]]

-- # CUSTOM FUNCTIONS & COMMANDS

-- RemoveAllEmptyLines
vim.api.nvim_create_user_command('RemoveAllEmptyLines', 'g/^$/d', {})

-- RemoveTrailingWhiteSpaces
vim.api.nvim_create_user_command('RemoveTrailingWhiteSpaces', ':%s/\\s\\+$//e', {})

-- StringKeyToSymbol
vim.cmd([[
function! StringKeyToSymbol() range
  execute a:firstline . ',' . a:lastline . 'norm 0t"lx0t"lx0t=xxxi: '
endfunction
command! -range StringKeyToSymbol <line1>,<line2>call StringKeyToSymbol()
]])

-- GFilesOrFiles
vim.api.nvim_create_user_command('GFilesOrFiles', function()
  vim.fn.system('git rev-parse --is-inside-work-tree')
  if vim.v.shell_error == 0 then
    vim.cmd('GFiles')
  else
    vim.cmd('Files')
  end
end, {})

-- JSONBeautify
vim.api.nvim_create_user_command('JSONBeautify', '%!jq .', {})

-- Del
vim.api.nvim_create_user_command('Del', function()
  local currentFile = vim.fn.resolve(vim.fn.expand('%:p'))
  if vim.fn.filereadable(currentFile) == 0 then
    print("current file unreadable " .. currentFile)
    return
  end
  vim.fn.system("rm " .. currentFile)
  vim.cmd("bd!")
end, {})

-- LineBreakAt
vim.cmd([[
function! LineBreakAt(bang, ...) range
  let save_search = @/
  if empty(a:bang)
    let before = ''
    let after = '\ze.'
    let repl = '&\r'
  else
    let before = '.\zs'
    let after = ''
    let repl = '\r&'
  endif
  let pat_list = map(deepcopy(a:000), "escape(v:val, '/\\.*$^~[')")
  if empty(pat_list)
    let find = @/
  else
    let find = join(pat_list, '\|')
  endif
  let find = before . '\%(' . find . '\)' . after
  execute a:firstline . ',' . a:lastline . 's/'. find . '/' . repl . '/ge'
  let @/ = save_search
endfunction
command! -bang -nargs=* -range LineBreakAt <line1>,<line2>call LineBreakAt('<bang>', <f-args>)
]])

-- Copy relative path
vim.keymap.set("n", "<leader>cr", function()
    local path = vim.fn.expand("%")
    vim.fn.setreg("+", path)
    print("Copied relative path: " .. path)
end, { desc = "Copy relative file path" })

-- Copy relative paths of all open buffers
vim.keymap.set("n", "<leader>cra", function()
    local paths = {}
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buflisted then
            local name = vim.api.nvim_buf_get_name(buf)
            if name ~= "" then
                table.insert(paths, vim.fn.fnamemodify(name, ":."))
            end
        end
    end
    local result = table.concat(paths, "\n")
    vim.fn.setreg("+", result)
    print("Copied " .. #paths .. " buffer paths")
end, { desc = "Copy relative paths of all open buffers" })

