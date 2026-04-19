if not status is-interactive
    exit
end

set -gx EDITOR nvim
set -gx VISUAL nvim

for dir in /opt/homebrew/bin $HOME/.local/bin $HOME/.cargo/bin $HOME/.asdf/bin
    test -d $dir; and fish_add_path -g $dir
end

if test -f $HOME/.asdf/asdf.fish
    source $HOME/.asdf/asdf.fish
end

if test -x $HOME/.local/bin/mise
    $HOME/.local/bin/mise activate fish | source
end

alias ll 'ls -lah'
alias l 'ls -latr'
alias latr 'exa -l -snew'
alias dive 'docker run -ti --rm -v /var/run/docker.sock:/var/run/docker.sock wagoodman/dive'

if type -q atuin
    atuin init fish | source
end

if type -q starship
    starship init fish | source
end
