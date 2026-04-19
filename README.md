# Installation-ZSH-for-Ubuntu


## Configuração Automatizada do ZSH (Zsh Setup Script)

Este repositório contém um script de automação para instalar e configurar o terminal ZSH com o framework Oh My Zsh, o tema Spaceship e diversos plugins essenciais para produtividade.

O script foi desenvolvido com base no tutorial de instalação fornecido.

## 🚀 Funcionalidades

O script automatiza as seguintes etapas:
* **Instalação do ZSH**: Define o ZSH como a shell padrão do sistema.
* **Oh My Zsh**: Instalação do framework base para gestão de configurações.
* **Spaceship Prompt**: Configuração de um prompt minimalista, potente e personalizável.
* **Plugins de Ecossistema**:
    * `zsh-autosuggestions`: Sugestões baseadas no histórico.
    * `zsh-syntax-highlighting`: Realce de sintaxe em tempo real.
    * Plugins adicionais configurados: `git`, `docker`, `python`, `npm`, `golang`, entre outros.
* **Tipografia**: Instalação da fonte `Ubuntu Mono Powerline` necessária para a exibição correta dos ícones.

## 📋 Pré-requisitos

Antes de executar, certifique-se de que o seu sistema é baseado em Debian/Ubuntu e que possui os seguintes pacotes instalados:
* `git`
* `curl`

```bash
sudo apt update && sudo apt install git curl -y
