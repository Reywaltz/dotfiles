sudo apt update && sudo apt upgrade -y

# ------------------------PYENV---------------------------------------
sudo apt install git make build-essential libssl-dev zlib1g-dev \
libbz2-dev libreadline-dev libsqlite3-dev curl git \
libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev libzstd-dev -y

curl -fsSL https://pyenv.run | bash

cat >> ~/.bashrc <<'EOF'
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - bash)"
eval "$(pyenv virtualenv-init -)"
EOF

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - bash)"

pyenv install 3.15
pyenv global 3.15
# ------------------------UV GLOBAL-----------------------------------
curl -LsSf https://astral.sh/uv/install.sh | sh

# ------------------------DOCKER INSTALLATION-------------------------
sudo apt install ca-certificates curl -y
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y

sudo groupadd docker
sudo usermod -aG docker $USER

# --------------------------NEOVIM------------------------------------
sudo apt install tree-sitter-cli -y
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /usr/local/ --strip-components=1 -xzf nvim-linux-x86_64.tar.gz
sudo rm -r nvim-linux-x86_64.tar.gz
# --------------------------TMUX---------------------------------------
sudo apt install tmux -y

# --------------------------DOTFILES------------------------------
git clone https://github.com/Reywaltz/dotfiles
mkdir -p ~/.config
cp -r dotfiles/nvim ~/.config/
cp -r dotfiles/tmux ~/.config/

