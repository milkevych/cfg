require'nvim-treesitter.configs'.setup {
    ensure_installed = {"lua", "c", "javascript", "go", "rust", "tsx", "java", "python", "typescript"},
    
    sync_install = false,
    auto_install = true,
    highlight = {
        enable = true, 
    },
}
