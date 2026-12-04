# fish_add_path --path "$HOME/.local/bin
# set -gx VISUAL code
#
# # ---- abbreviations ----
#
# # Git
# abbr -a gs "git status"
# abbr -a gl "git log --oneline --graph --decorate"
# abbr -a gpu "git pull"
# abbr -a gp "git push"
# abbr -a gpf "git push --force-with-lease"
# abbr -a ga "git add"
# abbr -a gc "git commit"
#
# # Go
# abbr -a gom "go mod tidy"
# abbr -a got "go test ./..."
# abbr -a gor "go run ."
# abbr -a gof "go fmt ./..."
# abbr -a gob "go build ./..."
#
# # System (Fedora-specific; kept as reference for this Arch system)
# abbr -a upg "sudo dnf upgrade -y"
# abbr -a upgr "sudo dnf upgrade --refresh -y"
# abbr -a upgc "sudo dnf upgrade --assumeno"
# abbr -a dsync "sudo dnf dsync --refresh && sudo dnf autoremove"
# abbr -a hist "sudo dnf history"
# abbr -a histi "sudo dnf history info"
# abbr -a dnfundo "sudo dnf history undo last"
# abbr -a dnfclean "sudo dnf clean all && sudo rm -rf /var/cache/dnf /var/cache/libdnf5"
#
# # System Arch
# # abbr -a upgr "sudo pacman -Syu"
#
# abbr -a duh "dust -d 1 || du -h --max-depth=1"
# abbr -a cls clear
# abbr -a cat "bat -P"
# abbr -a f "fd | fzf"
# abbr -a fe "fd | fzf | xargs nvim"
# abbr -a se "rg --line-number . | fzf | cut -d: -f1,2 | sed 's/:/ +/' | xargs nvim"
#
# function ls
#     if test (count $argv) -eq 0
#         eza --group-directories-first .
#     else
#         eza --group-directories-first $argv
#     end
# end
#
# function tree
#     if test (count $argv) -eq 0
#         eza --tree .
#     else
#         eza --tree $argv
#     end
# end
#
# # Functions
# function mkcd
#     mkdir -p $argv
#     cd $argv
# end
#
# function cheatsheet
#     cat /home/root-0/.config/fish/config.fish
# end
#
# export PATH="$HOME/.config/emacs/bin:$PATH"

##---- modular fish config below ----

fish_add_path --path "$HOME/.local/bin"

if status is-interactive
    command -sq starship; and starship init fish | source
    command -sq atuin; and atuin init fish --disable-up-arrow | source

    ## Delay shell integrations until the first fish_prompt
    function __lazy_init --on-event fish_prompt
        functions -e __lazy_init

        command -sq zoxide; and zoxide init fish | source
        command -sq fzf; and fzf --fish | FZF_CTRL_R_COMMAND= source
    end
end

set -gx LESS -R

# ----- local functions -----

for file in "$__fish_config_dir"/functions/local/*.fish
    test -f "$file"; and source "$file"
end
