# homebrew-tap

手元のMacを点検する小さなツールをHomebrewで入れるためのtap。

## 導入

```bash
brew tap hihats/tap
brew install hihats/tap/check-node-versions
brew install hihats/tap/check-ruby-versions
```

Homebrew 7以降、非公式tapのformulaは明示的な信頼が必要。上のように完全修飾名で入れると、そのformulaだけが信頼される（[Tap Trust](https://docs.brew.sh/Tap-Trust)）。

## 収録ツール

| formula | 何を点検するか | 本体 |
| --- | --- | --- |
| `check-node-versions` | Mac上のNode.js実体（Homebrew / nodenv / PATH / asdf）と`.node-version`等のピンを、Node.jsのセキュリティリリースとEOLに照らして判定する | [hihats/dotfiles](https://github.com/hihats/dotfiles) |
| `check-ruby-versions` | Mac上のRuby実体（Homebrew / rbenv / PATH / asdf）と`.ruby-version`等のピンを、Rubyのセキュリティリリースと系列の保守状況に照らして判定する | [hihats/dotfiles](https://github.com/hihats/dotfiles) |

## 更新

本体のリポジトリでタグを打ち、formulaの`tag`と`revision`を上げる。利用者側は次で追従する。

```bash
brew update && brew upgrade check-node-versions
```

未リリースの変更を試すときは`brew install --HEAD hihats/tap/check-node-versions`。

## 外す

```bash
brew uninstall check-node-versions check-ruby-versions
brew untap hihats/tap
```

formulaが入ったままだと`brew untap`は「Refusing to untap hihats/tap because it contains the following installed formulae」で拒否されるので、先にuninstallする。untapすると`brew update`でこのtapを取りに行かなくなる。
