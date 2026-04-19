# Guia de Customizacao: Temas e Plugins (ZSH)

Este guia orienta como personalizar o script `instalar_zsh.sh` para que o seu terminal fique exatamente do jeito que voce prefere antes de iniciar a instalacao.

## Onde mexer no script (resumo rapido)

- **Secao 4:** trocar tema externo (URL do `git clone`) ou comentar/remover se usar tema nativo.
- **Secao 5:** adicionar/remover plugins externos (linhas de `git clone`).
- **Secao 6:** ativar o tema no `sed` e ajustar a lista `PLUGINS="..."`.
- **Secao 7:** trocar a fonte (repositorio clonado) se quiser outra fonte.

## 1) Customizando o tema

O script vem configurado por padrao com o tema **Spaceship Prompt**, que e um tema externo de alta performance.

### Temas externos (customizados)

Se desejar usar outro tema que nao vem no Oh My Zsh (como o Powerlevel10k), voce deve:

- Alterar a URL de `git clone` na Secao 4 do script.
- Atualizar o comando `sed` na Secao 6 com o novo nome do tema.

**Ativacao do tema (onde muda no script):**

```sh
sed -i 's/ZSH_THEME="robbyrussell"/ZSH_THEME="nome_do_tema"/' ~/.zshrc
```

- Lista de temas externos: **Wiki de Temas Externos**.

### Temas nativos (ja inclusos)

Se preferir um tema classico que ja vem na instalacao do Oh My Zsh (como `robbyrussell` ou `agnoster`):

- Comente ou remova a Secao 4 (nao precisa clonar nada).
- Na Secao 6, altere o nome no comando `sed`:

```sh
sed -i 's/ZSH_THEME="spaceship"/ZSH_THEME="nome_do_tema"/' ~/.zshrc
```

## 2) Customizando plugins

Existem dois tipos de plugins no Oh My Zsh, e e importante saber a diferenca para nao quebrar o script:

### A) Plugins nativos (nao precisam de download)

Estes plugins ja vem dentro da pasta do Oh My Zsh. Voce so precisa listar o nome deles no script para que sejam ativados.

Exemplos no script: `git`, `docker`, `python`, `golang`, `npm`.

- Lista completa de plugins nativos: **Wiki de Plugins Oficiais**.

### B) Plugins externos (precisam de clone)

Estes sao criados pela comunidade e precisam ser baixados via Git para a pasta de customizacao.

Exemplos no script: `zsh-autosuggestions` e `zsh-syntax-highlighting`.

**Como adicionar um novo plugin:**

Se for externo, va na Secao 5 do script e adicione uma nova linha de `git clone`:

```sh
git clone https://github.com/usuario/projeto ${ZSH_CUSTOM}/plugins/nome-do-plugin
```

**Ativacao (para ambos):** va na Secao 6, localize a variavel `PLUGINS="..."` e adicione o nome do plugin dentro das aspas, separado por um espaco.

## 3) Como executar

Após fazer suas alteracoes no arquivo `instalar_zsh.sh`, salve-o e execute os seguintes comandos no terminal:

```sh
# 1. Dar permissao de execucao
chmod +x instalar_zsh.sh

# 2. Rodar o script
./instalar_zsh.sh
```

## Dicas importantes

- **Fontes:** temas como o Spaceship exigem fontes com suporte a icones (Powerline ou Nerd Fonts). Se os icones aparecerem como quadrados, verifique se a fonte foi instalada corretamente na Secao 7 e selecionada nas configuracoes do seu terminal.
- **Reinicializacao:** apos o termino do script, digite `zsh` ou reinicie sua sessao para que todas as mudancas visuais e de plugins sejam aplicadas.