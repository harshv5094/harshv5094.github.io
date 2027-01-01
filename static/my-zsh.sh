#!/usr/bin/env bash

# NOTE: Base Variable
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
dependency_list=("fzf" "eza")

# NOTE: dependency checker
for package in "${dependency_list[@]}"; do
  if ! command -v "$package" &>/dev/null; then
    echo -e "$package is not installed, please install it\n"
    exit 1
  fi
done

# NOTE: Banner
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
cat <<'EOF'
___  ___        ______    _     
|  \/  |       |___  /   | |    
| .  . |_   _     / / ___| |__  
| |\/| | | | |   / / / __| '_ \ 
| |  | | |_| | ./ /__\__ \ | | |
\_|  |_/\__, | \_____/___/_| |_|
         __/ |                  
        |___/                   
EOF

echo -e "** Welcome to my zsh shell setup **\n"

echo -e "** Setting up my zshrc config **"
[[ -f $HOME/.zshrc ]] && mv "$HOME/.zshrc"{,.bak}
curl https://raw.githubusercontent.com/harshv5094/dotfiles/refs/heads/main/.zshrc --output "$HOME/.zshrc"

echo -e "** Setting up my inputrc config **"
[[ -f $HOME/inputrc ]] && mv "$HOME/.inputrc"{,.bak}
curl https://raw.githubusercontent.com/harshv5094/dotfiles/refs/heads/main/.inputrc --output "$HOME/.inputrc"

git_config() {
  while true; do
    #shellcheck disable=SC2162
    read -p "Do you want my git config(Y/N): " choice

    case $choice in
    Y | y)
      echo -e "** Setting up my git config **"
      [[ -f $HOME/.gitconfig ]] && mv "$HOME/.gitconfig"{,.bak}
      curl https://raw.githubusercontent.com/harshv5094/dotfiles/refs/heads/main/.gitconfig --output "$HOME/.gitconfig"
      return
      ;;
    N | n)
      echo -e "** Skipping downloading .gitconfig **"
      return
      ;;
    *)
      echo -e "** Please select Y or N **"
      ;;
    esac
  done
}

git_config
