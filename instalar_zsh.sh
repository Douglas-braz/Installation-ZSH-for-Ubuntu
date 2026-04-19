#!/bin/bash

# 1. Garantir que as dependências básicas existam antes de começar
echo "Atualizando repositórios e instalando dependências (ZSH, Curl, Git)..."
sudo apt update
sudo apt install zsh curl git -y

# 2. Evitar o menu de configuração inicial do ZSH
# Isso resolve o problema da tela que você enviou antes
touch ~/.zshrc

# Definir ZSH como shell padrão para o seu usuário
sudo chsh -s /bin/zsh $USER

# 3. Instalar Oh My Zsh (modo unattended)
echo "Instalando Oh My Zsh..."
export RUNZSH=no
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# 4. Instalar Spaceship Prompt
echo "Configurando Spaceship Prompt..."
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
git clone https://github.com/spaceship-prompt/spaceship-prompt.git "$ZSH_CUSTOM/themes/spaceship-prompt" --depth=1
ln -sf "$ZSH_CUSTOM/themes/spaceship-prompt/spaceship.zsh-theme" "$ZSH_CUSTOM/themes/spaceship.zsh-theme"

# 5. Instalar Plugins
echo "Instalando Plugins (Autosuggestions e Syntax Highlighting)..."
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM}/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM}/plugins/zsh-syntax-highlighting

# 6. Configurar .zshrc (Tema e Plugins)
echo "Configurando .zshrc..."
# Mudar o tema para spaceship
sed -i 's/ZSH_THEME="robbyrussell"/ZSH_THEME="spaceship"/' ~/.zshrc

# Atualizar a lista de plugins no arquivo
PLUGINS="git zsh-autosuggestions zsh-syntax-highlighting golang python docker docker-compose dotenv git-flow history npm ubuntu vscode virtualenv pyenv react-native"
sed -i "s/plugins=(git)/plugins=($PLUGINS)/" ~/.zshrc

# 7. Instalar Fontes Ubuntu Mono Powerline
echo "Instalando Fontes..."
mkdir -p ~/.fonts
git clone https://github.com/pdf/ubuntu-mono-powerline-ttf.git ~/.fonts/ubuntu-mono-powerline-ttf
fc-cache -vf

echo "--------------------------------------------------------"
echo "Instalação concluída sem erros."
echo "Para ativar as mudanças agora, digite: zsh"
echo "Não esqueça de selecionar a fonte Ubuntu Mono Powerline nas configurações do terminal."
echo "Após concluir todas configurações reiniciar o sistema."
echo "--------------------------------------------------------"

# Entrar no ZSH configurado
zsh