# homebrew-xq

The Homebrew tap of [xq](https://github.com/freddi-kit/xq), a build queue and simulator lender for xcodebuild on one
Mac.

```sh
brew install freddi-kit/xq/xq
brew services start freddi-kit/xq/xq    # the menu bar app, now and at login
```

Update with `brew upgrade freddi-kit/xq/xq` and `brew services restart freddi-kit/xq/xq`. Always give the full name:
homebrew-core has an unrelated formula also named `xq`.

The formula pours a bottle built by xq's release workflow, so no compiler is needed. It needs Apple silicon and
macOS 14 or later. `Formula/xq.rb` comes from each release of xq (its `xq.rb`); see
[scripts/update-tap.sh](https://github.com/freddi-kit/xq/blob/main/scripts/update-tap.sh).
