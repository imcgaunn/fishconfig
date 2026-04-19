#!/usr/bin/env fish
# Symlink this repo into ~/.config/fish and install plugins + broot integration.

set -l repo (path resolve (status dirname))
set -l target $HOME/.config/fish

mkdir -p $target/functions

for file in config.fish fish_plugins
    ln -sfn $repo/$file $target/$file
end

for f in $repo/functions/*.fish
    ln -sfn $f $target/functions/(basename $f)
end

if not functions -q fisher
    curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
    fisher install jorgebucaran/fisher
end
fisher update

if type -q broot
    broot --install
end

atuin import zsh 2>/dev/null; or true

echo "done. run: chsh -s (which fish)"
