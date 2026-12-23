#!/usr/bin/env bash
# Instalador do Projeto Órbita (Mac)
# Uso (Terminal): curl -fsSL https://raw.githubusercontent.com/projeto-orbita/instalador/main/instalar.sh | bash
# Rodar de novo atualiza. Não apaga nada da sua agência.
ORG="projeto-orbita"; REPO="orbita"
URL="https://raw.githubusercontent.com/$ORG/instalador/main/instalar.sh"
FONTE="$HOME/.projeto-orbita/fonte"; COFRE="$HOME/Documents/Projeto-Orbita"; MIDIA="$HOME/Documents/Projeto-Orbita-Estudio"
titulo(){ printf "\n\033[36m==  %s\033[0m\n" "$1"; }; ok(){ printf "    \033[32mok\033[0m  %s\n" "$1"; }; aviso(){ printf "    \033[33m!\033[0m   %s\n" "$1"; }
tem(){ command -v "$1" >/dev/null 2>&1; }

# Tudo fica dentro de principal(): o bash lê o instalador inteiro antes de começar,
# assim nenhum programa "come" o resto do instalador pelo curl | bash.
principal(){
export HOMEBREW_NO_INSTALL_CLEANUP=1 HOMEBREW_NO_AUTOREMOVE=1 HOMEBREW_NO_ENV_HINTS=1  # não mexe no que já existe no Mac
orbita_tela(){
  printf '\n'
  printf '\033[38;5;214m  ● \033[38;5;214mMISSÃO 01\033[38;5;230m                                            \033[38;5;240mINSÍGNIA DE MISSÃO\033[0m\n'
  printf '\033[38;5;55m  ──────────────────────────────────────────────────────────────────────────\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m          \033[38;5;105m▄▄███▄▄\033[38;5;230m          \033[38;5;230m    \033[38;5;166m+\033[38;5;230m                    \033[38;5;240m.\033[38;5;230m              \033[38;5;166m+\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m        \033[38;5;105m\033[48;5;230m▀\033[49m\033[38;5;230m████\033[38;5;105m\033[48;5;230m▀\033[49m\033[38;5;105m████\033[38;5;105m\033[48;5;55m▀\033[49m\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m   \033[38;5;166m▄▄▄▄\033[38;5;105m█\033[38;5;230m██████\033[38;5;105m████\033[38;5;55m\033[48;5;105m▀\033[49m\033[38;5;55m█\033[38;5;166m▄▄▄▄\033[38;5;230m   \033[38;5;230m    \033[38;5;230mS E J A   B E M - V I N D O   A O\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;214m▄\033[38;5;166m\033[48;5;214m▀▀▀\033[49m\033[38;5;166m▀\033[38;5;230m \033[38;5;105m██\033[38;5;230m\033[48;5;105m▀\033[49m\033[38;5;230m███\033[38;5;230m\033[48;5;105m▀\033[49m\033[38;5;105m██████\033[38;5;55m██\033[38;5;230m \033[38;5;166m▀\033[38;5;166m\033[48;5;214m▀▀▀\033[49m\033[38;5;214m▄\033[38;5;230m    \033[38;5;214m█▀▀▀▄ █▀▀▀▄ ▄▀▀▀▄   ▀█▀ █▀▀▀▀ ▀▀█▀▀ ▄▀▀▀▄\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m \033[38;5;214m▀▀██▄\033[38;5;105m\033[48;5;214m▀▀▀▀▀▀\033[49m\033[38;5;105m███\033[38;5;105m\033[48;5;214m▀▀▀▀\033[49m\033[38;5;55m\033[48;5;214m▀▀\033[49m\033[38;5;214m▄██▀▀\033[38;5;230m \033[38;5;230m    \033[38;5;214m█▄▄▄▀ █▄▄▄▀ █   █    █  █▄▄▄    █   █   █\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m       \033[38;5;214m▀\033[38;5;214m\033[48;5;105m▀▀▀▀▀▀▀▀▀\033[49m\033[38;5;214m\033[48;5;55m▀▀\033[49m\033[38;5;214m▀\033[38;5;230m       \033[38;5;230m    \033[38;5;214m█     █ ▀▄  █   █ █  █  █       █   █   █\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m        \033[38;5;105m▀\033[38;5;55m▀█\033[38;5;105m\033[48;5;55m▀▀▀▀▀\033[49m\033[38;5;55m█▀▀\033[38;5;230m        \033[38;5;230m    \033[38;5;214m▀     ▀   ▀  ▀▀▀   ▀▀   ▀▀▀▀▀   ▀    ▀▀▀ \033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m            \033[38;5;55m▀▀▀\033[38;5;230m            \033[38;5;230m    \033[38;5;230m                              \033[38;5;240m.\033[38;5;230m         \033[38;5;166m+\033[0m\n'
  printf '\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m      \033[38;5;214m██\033[38;5;166m█\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m    \033[38;5;214m██\033[38;5;166m█▀▀\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m    \033[38;5;166m▀▀▀\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m  \033[38;5;214m██████\033[38;5;166m█\033[38;5;230m   \033[38;5;214m████████\033[38;5;166m█\033[38;5;230m   \033[38;5;214m████████\033[38;5;166m█\033[38;5;230m   \033[38;5;214m██████████\033[38;5;166m█\033[38;5;230m \033[38;5;214m██████████\033[38;5;166m█\033[38;5;230m   \033[38;5;214m██████\033[38;5;166m█\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;214m██\033[38;5;166m█▀▀▀▀▀\033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;214m██\033[38;5;166m█▀▀▀▀▀\033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;214m██\033[38;5;166m█▀▀▀▀▀\033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;166m▀▀▀▀\033[38;5;214m██\033[38;5;166m█▀▀▀▀\033[38;5;230m \033[38;5;166m▀▀▀▀\033[38;5;214m██\033[38;5;166m█▀▀▀▀\033[38;5;230m \033[38;5;214m██\033[38;5;166m█▀▀▀▀▀\033[38;5;214m██\033[38;5;166m█\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m         \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;214m████████\033[38;5;166m█▀▀\033[38;5;230m \033[38;5;214m████████\033[38;5;166m█▀▀\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m         \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██████████\033[38;5;166m█\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;214m██\033[38;5;166m█▀\033[38;5;214m██\033[38;5;166m█▀▀\033[38;5;230m   \033[38;5;214m██\033[38;5;166m█▀▀▀▀▀\033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m         \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█▀▀▀▀▀\033[38;5;214m██\033[38;5;166m█\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;166m▀▀\033[38;5;214m██\033[38;5;166m█\033[38;5;230m   \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m         \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;166m▀▀\033[38;5;214m██████\033[38;5;166m█▀▀\033[38;5;230m \033[38;5;214m██\033[38;5;166m█\033[38;5;230m   \033[38;5;166m▀▀\033[38;5;214m██\033[38;5;166m█\033[38;5;230m \033[38;5;214m████████\033[38;5;166m█▀▀\033[38;5;230m \033[38;5;214m██████████\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[38;5;230m     \033[38;5;214m██\033[38;5;166m█\033[0m\n'
  printf '\033[38;5;230m   \033[38;5;230m  \033[38;5;166m▀▀▀▀▀▀▀\033[38;5;230m   \033[38;5;166m▀▀▀\033[38;5;230m     \033[38;5;166m▀▀▀\033[38;5;230m \033[38;5;166m▀▀▀▀▀▀▀▀▀\033[38;5;230m   \033[38;5;166m▀▀▀▀▀▀▀▀▀▀▀\033[38;5;230m     \033[38;5;166m▀▀▀\033[38;5;230m     \033[38;5;166m▀▀▀\033[38;5;230m     \033[38;5;166m▀▀▀\033[0m\n'
  printf '\033[38;5;240m   .      +          .        +            .         +        .\033[0m\n'
  printf '\033[38;5;55m  ──────────────────────────────────────────────────────────────────────────\033[0m\n'
  printf '\n   \033[38;5;214m► \033[39m%s\033[0m\n\n' "$1"
}
clear
orbita_tela "INSTALAÇÃO   CERCA DE 15 MINUTOS   NÃO FECHE O TERMINAL"

ACEITE="$HOME/.projeto-orbita/aceite-licenca.txt"
titulo "Licença de Uso do Projeto Órbita (versão 1.0)"
if [ -f "$ACEITE" ]; then ok "Licença de Uso já aceita neste computador"; else
  echo "    Resumo:"
  echo "    - Uso para a SUA agência, em até 2 computadores. Pessoal e intransferível."
  echo "    - Proibido revender, compartilhar, publicar ou passar o acesso a terceiros."
  echo "    - O que você criar com o Projeto Órbita é seu e dos seus clientes."
  echo "    - Requer assinatura paga do Claude (plano Max recomendado). Sem garantia de resultado comercial."
  echo "    - Arrependimento em até 7 dias. Com reembolso, o acesso é retirado."
  echo "    Licença completa: https://github.com/$ORG/instalador/blob/main/LICENCA.md"
  read -r -p "    Digite ACEITO para aceitar a Licença de Uso e continuar: " R </dev/tty
  [ "$(printf "%s" "$R" | tr '[:lower:]' '[:upper:]' | tr -d ' ')" = "ACEITO" ] || { aviso "Instalação cancelada: a Licença de Uso não foi aceita."; exit 0; }
  mkdir -p "$(dirname "$ACEITE")"; printf "versao=1.0\ndata=%s\ncomputador=%s\n" "$(date '+%Y-%m-%d %H:%M')" "$(scutil --get ComputerName 2>/dev/null || hostname)" > "$ACEITE"
  ok "Licença de Uso aceita"
fi

titulo "1/6  Ferramentas do computador"
# Programas do Projeto Órbita ficam em ~/.projeto-orbita. No PATH do Mac entram no FIM,
# para nunca passar na frente do que já existe no computador (outros projetos continuam iguais).
BIN="$HOME/.projeto-orbita/bin"; RT="$HOME/.projeto-orbita/runtime"; mkdir -p "$BIN" "$RT"; export PATH="$RT:$BIN:$PATH"
for rc in "$HOME/.zprofile" "$HOME/.bash_profile"; do
  [ -f "$rc" ] && sed -i '' '/\.projeto-orbita\/bin/d' "$rc" 2>/dev/null
  echo 'export PATH="$PATH:$HOME/.projeto-orbita/bin"  # Projeto Órbita' >> "$rc"
done
if ! tem brew; then
  echo "    Instalando o Homebrew (vai pedir a senha do Mac)..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" </dev/tty
fi
eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv 2>/dev/null)"
if [ "$(uname -m)" = "x86_64" ]; then
  # Mac Intel: desde set/2026 o Homebrew não tem programas prontos para Intel e montaria tudo do zero (horas).
  # Aqui baixamos as versões prontas oficiais de cada programa.
  echo "    Mac Intel: baixando as versões prontas dos programas (alguns minutos)..."
  xcode-select -p >/dev/null 2>&1 || { xcode-select --install 2>/dev/null; aviso "Clique em Instalar na janela das ferramentas de linha de comando. Quando terminar, cole o comando de novo."; exit 1; }
  T="$(mktemp -d)"
  if ! "$BIN/gh" --version >/dev/null 2>&1; then
    # versão pela página de "latest" (sem usar a API do GitHub, que limita pedidos)
    V="$(curl -fsSLI -o /dev/null -w '%{url_effective}' https://github.com/cli/cli/releases/latest 2>/dev/null | sed -n 's|.*/tag/v||p')"; V="${V:-2.103.3}"
    curl -fsSL -o "$T/gh.zip" "https://github.com/cli/cli/releases/download/v$V/gh_${V}_macOS_amd64.zip" 2>/dev/null \
      || curl -fsSL -o "$T/gh.zip" "https://github.com/cli/cli/releases/download/v2.103.3/gh_2.103.3_macOS_amd64.zip" 2>/dev/null
    unzip -oq "$T/gh.zip" -d "$T/gh" 2>/dev/null && cp "$T"/gh/gh_*/bin/gh "$BIN/" && chmod +x "$BIN/gh"
  fi
  "$BIN/gh" --version >/dev/null 2>&1 && ok "GitHub CLI" || aviso "Não consegui baixar o GitHub CLI."
  for b in ffmpeg ffprobe; do
    if ! "$BIN/$b" -version >/dev/null 2>&1; then
      rm -f "$T/$b.zip"
      curl -fsSL -o "$T/$b.zip" "https://ffmpeg.martin-riedl.de/redirect/latest/macos/amd64/release/$b.zip" 2>/dev/null \
        || curl -fsSL -A "Mozilla/5.0" -o "$T/$b.zip" "https://evermeet.cx/ffmpeg/$b-9.1.zip" 2>/dev/null
      unzip -oq "$T/$b.zip" -d "$T/$b" 2>/dev/null && find "$T/$b" -type f -name "$b" -exec cp {} "$BIN/$b" \; && chmod +x "$BIN/$b"
      xattr -d com.apple.quarantine "$BIN/$b" 2>/dev/null
    fi
  done
  "$BIN/ffmpeg" -version >/dev/null 2>&1 && ok "FFmpeg" || aviso "Não consegui baixar o FFmpeg (vídeos). O resto funciona; cole o comando de novo mais tarde."
  if ! "$RT/node" --version >/dev/null 2>&1; then
    NF="$(curl -fsSL https://nodejs.org/dist/latest-v24.x/SHASUMS256.txt | awk '/darwin-x64.tar.gz$/{print $2}' | head -1)"
    curl -fsSL -o "$T/node.tgz" "https://nodejs.org/dist/latest-v24.x/$NF" && rm -rf "$HOME/.projeto-orbita/node" && mkdir -p "$HOME/.projeto-orbita/node" \
      && tar -xzf "$T/node.tgz" -C "$HOME/.projeto-orbita/node" --strip-components 1
    for b in node npm npx; do ln -sf "$HOME/.projeto-orbita/node/bin/$b" "$RT/$b"; done
    rm -f "$BIN/node" "$BIN/npm" "$BIN/npx"
  fi
  "$RT/node" --version >/dev/null 2>&1 && ok "Node.js" || aviso "Não consegui baixar o Node.js."
  if ! "$BIN/uv" --version >/dev/null 2>&1; then
    curl -LsSf https://astral.sh/uv/install.sh | env UV_INSTALL_DIR="$BIN" UV_NO_MODIFY_PATH=1 INSTALLER_NO_MODIFY_PATH=1 sh >/dev/null 2>&1
  fi
  "$BIN/uv" python install 3.12 >/dev/null 2>&1
  PY="$("$BIN/uv" python find 3.12 2>/dev/null)"
  [ -n "$PY" ] && ln -sf "$PY" "$RT/python3" && ln -sf "$PY" "$RT/python"; rm -f "$BIN/python3" "$BIN/python3.12"
  rm -rf "$T"
  [ -n "$PY" ] && ok "Python 3.12"
  tem gh || { aviso "Sem o GitHub CLI não dá para continuar. Confira a internet e cole o comando de novo."; exit 1; }
  [ -n "$PY" ] || { aviso "Não consegui instalar o Python. Cole o comando de novo."; exit 1; }
else
  for f in git gh python@3.12 ffmpeg node; do brew list "$f" >/dev/null 2>&1 || brew install "$f"; done
  PY="$(brew --prefix python@3.12)/bin/python3.12"
fi
[ -d "/Applications/Obsidian.app" ] || brew install --cask obsidian
[ -d "/Applications/Claude.app" ] || brew install --cask claude || aviso "Baixe o app do Claude em claude.ai/download (opcional)."
tem claude || brew install --cask claude-code || { curl -fsSL https://claude.ai/install.sh | bash; }
[ -x "$HOME/.local/bin/claude" ] && export PATH="$HOME/.local/bin:$PATH"
ok "Git, GitHub CLI, Python, FFmpeg, Obsidian e Claude Code"

titulo "2/6  Entrar no GitHub"
gh auth status >/dev/null 2>&1 || { echo "    Vai abrir o navegador. Copie o código, cole no GitHub e autorize."; gh auth login --hostname github.com --git-protocol https --web </dev/tty; }
USUARIO="$(gh api user --jq .login 2>/dev/null)"; [ -n "$USUARIO" ] || { aviso "Não consegui entrar no GitHub. Rode de novo."; exit 1; }
ok "GitHub: $USUARIO"
grep -q "^github=" "$ACEITE" || echo "github=$USUARIO" >> "$ACEITE"

titulo "3/6  Licença do Projeto Órbita"
aceitar(){ for id in $(gh api user/repository_invitations --jq ".[] | select(.repository.full_name==\"$ORG/$REPO\") | .id" 2>/dev/null); do gh api -X PATCH "user/repository_invitations/$id" >/dev/null && ok "Convite aceito"; done; }
acesso(){ gh api "repos/$ORG/$REPO" --silent >/dev/null 2>&1; }
aceitar
if ! acesso; then
  if [ -z "$(gh issue list -R "$ORG/instalador" --author "$USUARIO" --state open --json number --jq '.[].number' 2>/dev/null)" ]; then
    gh issue create -R "$ORG/instalador" --title "Pedido de acesso: $USUARIO" --body "Pedido de licença do Projeto Órbita.

Usuário do GitHub: **$USUARIO**

Licença de Uso v1.0 aceita na instalação em $(grep "^data=" "$ACEITE" | cut -d= -f2).

Para liberar, comente **liberar** neste pedido (ou adicione o rótulo liberar)." >/dev/null && ok "Pedido de acesso enviado (usuário $USUARIO)" || { aviso "Não consegui enviar o pedido. Rode de novo."; exit 1; }
  else ok "Seu pedido de acesso já está enviado (usuário $USUARIO)"; fi
  echo "    Aguardando a aprovação da sua licença. Assim que for aprovada, a instalação continua sozinha."
  echo "    (Se precisar fechar, rode o mesmo comando depois: ele continua de onde parou.)"
  n=0; until acesso; do sleep 20; aceitar; printf "."; n=$((n+1)); [ $n -ge 720 ] && { echo; aviso "Ainda aguardando. Rode mais tarde."; exit 0; }; done; echo
fi
ok "Licença liberada"

titulo "4/6  Baixando o Projeto Órbita"
if [ -d "$FONTE/.git" ]; then git -c credential.helper= -c "credential.helper=!gh auth git-credential" -C "$FONTE" pull --ff-only; else mkdir -p "$(dirname "$FONTE")"; git -c credential.helper= -c "credential.helper=!gh auth git-credential" clone "https://github.com/$ORG/$REPO.git" "$FONTE"; fi
[ -f "$FONTE/Projeto-Orbita/CLAUDE.md" ] || { aviso "O download não terminou. Rode de novo."; exit 1; }
if [ -f "$COFRE/CLAUDE.md" ]; then
  "$PY" "$FONTE/Projeto-Orbita/instalacao/atualizar.py" "$FONTE/Projeto-Orbita" "$COFRE"; ok "Cofre atualizado (clientes, cérebro e tarefas preservados)"
else
  mkdir -p "$COFRE"; cp -R "$FONTE/Projeto-Orbita/." "$COFRE/"; ok "Cofre criado em $COFRE"
fi
if [ ! -f "$COFRE/agencia/licenca.md" ] || grep -q "titular_github: pendente" "$COFRE/agencia/licenca.md"; then
  V=$(grep "^versao=" "$ACEITE" | cut -d= -f2); D=$(grep "^data=" "$ACEITE" | cut -d= -f2); G=$(grep "^github=" "$ACEITE" | cut -d= -f2); C=$(grep "^computador=" "$ACEITE" | cut -d= -f2)
  printf -- "---\ntipo: licenca\nproduto: Projeto Órbita\nversao_licenca: %s\ntitular_github: %s\naceite_em: %s\ncomputador: %s\n---\n\n# Licença deste cofre\n\nEste Projeto Órbita está licenciado para a conta do GitHub **%s**, com aceite da Licença de Uso v%s em %s. Uso pessoal e intransferível, para uma agência, em até 2 computadores. Texto completo: [[LICENCA]].\n" "$V" "$G" "$D" "$C" "$G" "$V" "$D" > "$COFRE/agencia/licenca.md"
fi
[ -d "$HOME/Documents/Projeto-Orbita-Midia" ] && [ ! -d "$MIDIA" ] && mv "$HOME/Documents/Projeto-Orbita-Midia" "$MIDIA" && ok "Pasta de mídia renomeada para Projeto-Orbita-Estudio (nada foi apagado)"
[ -d "$MIDIA/_modelo" ] || { mkdir -p "$MIDIA"; cp -R "$FONTE/Projeto-Orbita-Estudio/." "$MIDIA/"; ok "Pasta do Estúdio criada"; }

titulo "5/6  Componentes (pode demorar alguns minutos)"
"$PY" -m pip install --upgrade pip --quiet --break-system-packages 2>/dev/null || "$PY" -m pip install --upgrade pip --quiet
"$PY" -m pip install playwright faster-whisper pillow pyyaml --quiet --break-system-packages 2>/dev/null || "$PY" -m pip install playwright faster-whisper pillow pyyaml --quiet
# recorte da pessoa nos vídeos (texto atrás); se não houver versão para este Mac, o resto funciona igual
"$PY" -m pip install mediapipe opencv-python numpy --quiet --break-system-packages 2>/dev/null || "$PY" -m pip install mediapipe opencv-python numpy --quiet 2>/dev/null || aviso "Texto atrás da pessoa nos vídeos indisponível neste Mac (o resto funciona)."
"$PY" -m playwright install chromium
"$PY" "$COFRE/instalacao/sincronizar.py"; ok "Agentes, skills e permissões prontos"

titulo "6/6  Obsidian e atalhos"
if pgrep -x Obsidian >/dev/null; then aviso "Feche o Obsidian e use 'Abrir pasta como cofre' > Documentos/Projeto-Orbita."
else "$PY" - "$COFRE" <<'PY'
import json, os, sys, time, secrets, pathlib
cfg = pathlib.Path.home() / "Library/Application Support/obsidian/obsidian.json"; cfg.parent.mkdir(parents=True, exist_ok=True)
d = json.loads(cfg.read_text()) if cfg.exists() else {}
v = d.setdefault("vaults", {})
if not any(x.get("path") == sys.argv[1] for x in v.values()):
    v[secrets.token_hex(8)] = {"path": sys.argv[1], "ts": int(time.time() * 1000), "open": True}
    cfg.write_text(json.dumps(d))
PY
ok "Cofre registrado no Obsidian"; fi
cat > "$HOME/Desktop/Projeto Órbita.command" <<EOF
#!/bin/bash
bash "$COFRE/instalacao/abrir-orbita.sh"
EOF
cat > "$HOME/Desktop/Atualizar Projeto Órbita.command" <<EOF
#!/bin/bash
curl -fsSL $URL | bash
EOF
chmod +x "$HOME/Desktop/Projeto Órbita.command" "$HOME/Desktop/Atualizar Projeto Órbita.command"
for par in "Projeto Órbita|orbita" "Atualizar Projeto Órbita|orbita-atualizar"; do
  ALVO="$HOME/Desktop/${par%%|*}.command"; ICO="$COFRE/instalacao/icones/${par##*|}.png"
  [ -f "$ICO" ] && osascript -l JavaScript -e "ObjC.import('AppKit'); \$.NSWorkspace.sharedWorkspace.setIconForFileOptions(\$.NSImage.alloc.initWithContentsOfFile('$ICO'), '$ALVO', 0)" >/dev/null 2>&1
done
ok "Atalhos na Mesa"
open "obsidian://open?path=$("$PY" -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "$COFRE")" 2>/dev/null
VERSAO=$(grep -o '\*\*Projeto Órbita\*\* [0-9][^ ]*' "$COFRE/sistema/versao.md" 2>/dev/null | head -1 | sed 's/.* //')
printf "\n\033[32m   Projeto Órbita instalado.\033[0m\n"
if [ -n "$VERSAO" ]; then printf "\033[32m   Versão %s\033[0m\n" "$VERSAO"; fi
printf "\n"
echo "   1. Obsidian: o cofre abre na página 'Comece aqui'. Deixe o plugin principal 'Bases' ligado."
echo "   2. Clique em 'Projeto Órbita' na Mesa. Faça login no Claude, confie na pasta e diga oi ao Maestro."
echo "      (No app do Claude: aba Code > abrir a pasta Documentos/Projeto-Orbita.)"
echo "   3. Para atualizar: 'Atualizar Projeto Órbita' na Mesa."
}
if [ -t 1 ] && [ -r /dev/tty ]; then principal "$@" </dev/tty; else principal "$@"; fi
