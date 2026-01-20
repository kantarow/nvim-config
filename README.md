# Neovim Configuration for Ruby Development

Ruby開発に最適化されたNeovim設定です。LSP、自動補完、便利なキーマッピングを含みます。

## 特徴

- 🚀 Ruby LSP (ruby-lsp, rubocop) による高度な開発支援
- ✨ nvim-cmp による自動補完
- 🎨 One カラースキーム
- 📁 NERDTree + fzf によるファイル操作
- 🤖 GitHub Copilot 統合
- ⚡ 快適なキーマッピング

## 前提条件

- Neovim >= 0.8.0
- Ruby >= 3.0
- Git
- Node.js (Copilot用)

## インストール

### 1. この設定をクローン

```bash
# 既存の設定をバックアップ
mv ~/.config/nvim ~/.config/nvim.backup

# この設定をクローン
git clone https://github.com/kantarow/nvim-config.git ~/.config/nvim
```

### 2. プラグインマネージャー（vim-plug）をインストール

```bash
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
```

### 3. Neovimを起動してプラグインをインストール

**重要**: 初回起動時は以下の手順でプラグインをインストールする必要があります。

```bash
# Neovimを起動
nvim

# プラグインをインストール（Neovim内で実行）
:PlugInstall

# インストールが完了したらNeovimを再起動
:q
nvim
```

### 4. LSPツールをインストール

```vim
:MasonInstall ruby-lsp rubocop
```

これでRuby開発環境の準備が完了です。

## 基本操作ガイド

### 基本キーマッピング

| キー | モード | 機能 |
|------|--------|------|
| `jj` | Insert | ESCと同じ（ノーマルモードに戻る） |
| `T` | Normal | NERDTreeを開く |
| `Ctrl+p` | Normal | ファイル検索 |
| `Ctrl+g` | Normal | Git管理ファイル検索 |

### LSPキーマッピング

#### ナビゲーション

| キー | 機能 | 説明 |
|------|------|------|
| `gd` | 定義ジャンプ | カーソル下のメソッド・クラスの定義に移動 |
| `gD` | 宣言ジャンプ | 宣言箇所に移動 |
| `gi` | 実装ジャンプ | 実装箇所に移動 |
| `gr` | 参照検索 | カーソル下のシンボルの使用箇所を検索 |
| `K` | ホバー情報 | ドキュメント・型情報を表示 |

#### エラー・診断

| キー | 機能 | 説明 |
|------|------|------|
| `[d` | 前のエラー | 前の診断メッセージに移動 |
| `]d` | 次のエラー | 次の診断メッセージに移動 |
| `<Space>d` | エラー詳細 | カーソル位置のエラー詳細を表示 |

#### コードアクション

| キー | 機能 | 説明 |
|------|------|------|
| `<Space>ca` | コードアクション | 利用可能なコードアクションを表示 |
| `<Space>rn` | リネーム | シンボルをリネーム |
| `<Space>f` | フォーマット | コードを整形 |

### 自動補完

| キー | 機能 |
|------|------|
| `Tab` | 次の補完候補 |
| `Shift+Tab` | 前の補完候補 |
| `Enter` | 補完を確定 |
| `Ctrl+Space` | 手動で補完を起動 |
| `Ctrl+e` | 補完をキャンセル |
| `Ctrl+f` | ドキュメントを下スクロール |
| `Ctrl+b` | ドキュメントを上スクロール |

## 実践的なワークフロー例

### 1. Rubyファイルを編集する

```bash
nvim app/models/user.rb
```

- `K` でメソッドのドキュメントを確認
- `gd` でメソッド定義にジャンプ
- `Ctrl+o` で元の位置に戻る

### 2. エラーを修正する

```ruby
# エラーがある場合、行番号の横にアイコンが表示される
def invalid_method
  undefined_variable  # ✖ エラー表示
end
```

- `]d` で次のエラーに移動
- `<Space>d` でエラー詳細を表示
- `<Space>ca` で利用可能な修正方法を確認

### 3. リファクタリング

```ruby
def old_method_name
  # 処理
end
```

- メソッド名にカーソルを置く
- `<Space>rn` を押す
- 新しい名前を入力
- すべての参照箇所が自動的に更新される

### 4. コードフォーマット

```ruby
def messy_code
some_code
  bad_indent
end
```

- `<Space>f` でRubocopによる自動整形

## プラグイン一覧

### コア機能
- **nvim-lspconfig** - LSP設定
- **mason.nvim** - LSPサーバー管理
- **nvim-cmp** - 自動補完エンジン
- **LuaSnip** - スニペットエンジン

### ファイル操作
- **NERDTree** - ファイルツリー
- **fzf.vim** - ファジーファインダー

### 開発支援
- **copilot.vim** - GitHub Copilot
- **vim-polyglot** - 多言語シンタックスハイライト
- **vim-gin** - Git操作

### UI
- **vim-airline** - ステータスライン
- **onehalf** / **everforest** / **vim-one** - カラースキーム

## カスタマイズ

### LSPサーバーを追加する

`init.lua`の`servers`テーブルに追加：

```lua
local servers = {
  ruby_lsp = {},
  rubocop = {},
  solargraph = {},  -- 例：Solargraphを追加
}
```

### キーマッピングを変更する

`init.lua`で好みのキーマッピングを設定：

```lua
vim.keymap.set('n', '<C-n>', ':NERDTreeToggle<CR>', { silent = true, noremap = true })
```

### カラースキームを変更する

`init.lua`の最後の方：

```lua
vim.cmd[[colorscheme everforest]]  -- oneから変更
set.background = 'dark'
vim.g.airline_theme='everforest'
```

## トラブルシューティング

### LSPが動かない

```vim
:LspInfo
```

で状態を確認。ruby-lspがインストールされているか確認：

```vim
:Mason
```

### 補完が表示されない

1. プラグインが正しくインストールされているか確認：`:PlugStatus`
2. LSPが起動しているか確認：`:LspInfo`
3. Neovimを再起動

### エラーアイコンが文字化けする

フォントにNerd Font系を使用してください：
- [Nerd Fonts](https://www.nerdfonts.com/)

### rbenvのRubyパスを更新する

`init.lua`の17行目を自分の環境に合わせて変更：

```lua
vim.g.ruby_host_prog = '/Users/kantarow/.rbenv/versions/YOUR_VERSION/bin/neovim-ruby-host'
```

## 参考リンク

- [Neovim公式ドキュメント](https://neovim.io/doc/)
- [ruby-lsp](https://github.com/Shopify/ruby-lsp)
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- [mason.nvim](https://github.com/williamboman/mason.nvim)

## ライセンス

MIT
