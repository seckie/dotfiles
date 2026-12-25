local opt = vim.opt

opt.number = true         -- 行番号を表示
opt.tabstop = 4           -- タブ幅
opt.shiftwidth = 4        -- インデント幅
opt.expandtab = true      -- タブをスペースに変換　
opt.smartindent = true    -- 賢いインデント
opt.termguicolors = true  -- 24bitカラーを有効化
opt.clipboard = 'unnamedplus' -- yankをシステムクリップボードに連携
opt.cursorline = true     -- カーソル業をハイライト
opt.autochdir = true      -- ファイルのディレクトリに自動で移動

-- macOS: normal mode に戻ったら ASCII 入力ソースを選択する
if vim.fn.has('mac') == 1 then
    -- im-select (brew install im-select) を非同期で呼び出し、UI をブロックしない
    local ascii_source = 'com.apple.keylayout.ABC'
    local function disable_ime()
        if vim.fn.executable('im-select') == 0 then
            return
        end
        vim.system({ 'im-select', ascii_source }, { text = true }, function(res)
            if res.code ~= 0 then
                vim.schedule(function()
                    vim.notify('Failed to select ASCII input source: ' .. (res.stderr or ''), vim.log.levels.ERROR)
                end)
            end
        end)
    end

    vim.api.nvim_create_autocmd('InsertLeave', {
        callback = disable_ime,
    })

    -- CTRL-C は InsertLeave を発生させないため、キー処理にも切替を追加
    vim.keymap.set('i', '<C-c>', function()
        disable_ime()
        return '<C-c>'
    end, { expr = true, desc = 'Disable IME and leave insert mode' })
end

