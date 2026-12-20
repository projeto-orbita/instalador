#!/usr/bin/env bash
# Instalador do Projeto Órbita (Mac)
# Uso (Terminal): curl -fsSL https://raw.githubusercontent.com/projeto-orbita/instalador/main/instalar.sh | bash
# Rodar de novo atualiza. Não apaga nada da sua agência.
ORG="projeto-orbita"; REPO="orbita"
URL="https://raw.githubusercontent.com/$ORG/instalador/main/instalar.sh"
FONTE="$HOME/.projeto-orbita/fonte"; COFRE="$HOME/Documents/Projeto-Orbita"; MIDIA="$HOME/Documents/Projeto-Orbita-Midia"
titulo(){ printf "\n\033[36m==  %s\033[0m\n" "$1"; }; ok(){ printf "    \033[32mok\033[0m  %s\n" "$1"; }; aviso(){ printf "    \033[33m!\033[0m   %s\n" "$1"; }
tem(){ command -v "$1" >/dev/null 2>&1; }
clear
printf "\n\033[36m   Seja bem-vindo ao Projeto Órbita\n   Instalação (cerca de 15 minutos)\033[0m\n"

titulo "1/6  Ferramentas do computador"
if ! tem brew; then
  echo "    Instalando o Homebrew (vai pedir a senha do Mac)..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" </dev/tty
  eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"
fi
for f in git gh python@3.12 ffmpeg node; do brew list "$f" >/dev/null 2>&1 || brew install "$f"; done
[ -d "/Applications/Obsidian.app" ] || brew install --cask obsidian
[ -d "/Applications/Claude.app" ] || brew install --cask claude || aviso "Baixe o app do Claude em claude.ai/download (opcional)."
tem claude || brew install --cask claude-code
PY="$(brew --prefix python@3.12)/bin/python3.12"
ok "Git, GitHub CLI, Python, FFmpeg, Obsidian e Claude Code"

titulo "2/6  Entrar no GitHub"
gh auth status >/dev/null 2>&1 || { echo "    Vai abrir o navegador. Copie o código, cole no GitHub e autorize."; gh auth login --hostname github.com --git-protocol https --web </dev/tty; }
gh auth setup-git >/dev/null 2>&1
USUARIO="$(gh api user --jq .login 2>/dev/null)"; [ -n "$USUARIO" ] || { aviso "Não consegui entrar no GitHub. Rode de novo."; exit 1; }
ok "GitHub: $USUARIO"

titulo "3/6  Licença do Projeto Órbita"
aceitar(){ for id in $(gh api user/repository_invitations --jq ".[] | select(.repository.full_name==\"$ORG/$REPO\") | .id" 2>/dev/null); do gh api -X PATCH "user/repository_invitations/$id" >/dev/null && ok "Convite aceito"; done; }
acesso(){ gh api "repos/$ORG/$REPO" --silent >/dev/null 2>&1; }
aceitar
if ! acesso; then
  echo "    Para liberar a sua licença, digite o e-mail que você usou na compra."
  EMAIL=""; until printf "%s" "$EMAIL" | grep -Eq '^[^@ ]+@[^@ ]+\.[^@ ]+$'; do read -r -p "    E-mail da compra: " EMAIL </dev/tty; EMAIL="$(printf "%s" "$EMAIL" | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')"; done
  CODIGO="$(printf "%s" "$EMAIL" | shasum -a 256 | cut -c1-16)"
  CORPO="Pedido de licença do Projeto Órbita.

Usuário do GitHub: **$USUARIO**

Código da compra: \`$CODIGO\`

A liberação é automática quando a compra é confirmada. Liberação manual: comente **liberar** neste pedido."
  NUM="$(gh issue list -R "$ORG/instalador" --author "$USUARIO" --state open --json number --jq '.[0].number' 2>/dev/null)"
  if [ -n "$NUM" ]; then gh issue edit "$NUM" -R "$ORG/instalador" --body "$CORPO" >/dev/null && ok "Pedido de acesso atualizado (usuário $USUARIO)"
  else gh issue create -R "$ORG/instalador" --title "Pedido de acesso: $USUARIO" --body "$CORPO" >/dev/null && ok "Pedido de acesso enviado (usuário $USUARIO)" || { aviso "Não consegui enviar o pedido. Rode de novo."; exit 1; }; fi
  echo "    Aguardando a aprovação da sua licença. Assim que for aprovada, a instalação continua sozinha."
  echo "    (Se precisar fechar, rode o mesmo comando depois: ele continua de onde parou.)"
  n=0; until acesso; do sleep 20; aceitar; printf "."; n=$((n+1)); [ $n -ge 720 ] && { echo; aviso "Ainda aguardando. Rode mais tarde."; exit 0; }; done; echo
fi
ok "Licença liberada"

titulo "4/6  Baixando o Projeto Órbita"
if [ -d "$FONTE/.git" ]; then git -C "$FONTE" pull --ff-only; else mkdir -p "$(dirname "$FONTE")"; git clone "https://github.com/$ORG/$REPO.git" "$FONTE"; fi
[ -f "$FONTE/Projeto-Orbita/CLAUDE.md" ] || { aviso "O download não terminou. Rode de novo."; exit 1; }
if [ -f "$COFRE/CLAUDE.md" ]; then
  "$PY" "$FONTE/Projeto-Orbita/instalacao/atualizar.py" "$FONTE/Projeto-Orbita" "$COFRE"; ok "Cofre atualizado (clientes, cérebro e tarefas preservados)"
else
  mkdir -p "$COFRE"; cp -R "$FONTE/Projeto-Orbita/." "$COFRE/"; ok "Cofre criado em $COFRE"
fi
[ -d "$MIDIA/_modelo" ] || { mkdir -p "$MIDIA"; cp -R "$FONTE/Projeto-Orbita-Midia/." "$MIDIA/"; ok "Pasta de mídia criada"; }

titulo "5/6  Componentes (pode demorar alguns minutos)"
"$PY" -m pip install --upgrade pip --quiet --break-system-packages 2>/dev/null || "$PY" -m pip install --upgrade pip --quiet
"$PY" -m pip install playwright faster-whisper pillow pyyaml --quiet --break-system-packages 2>/dev/null || "$PY" -m pip install playwright faster-whisper pillow pyyaml --quiet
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
printf '\\033]0;Projeto Órbita\\007'; clear
printf "\\n\\033[36m   ◉  PROJETO ÓRBITA\\033[0m\\n   O Maestro e a equipe estão prontos. Diga oi para começar.\\n\\n"
cd "$COFRE" && claude
EOF
cat > "$HOME/Desktop/Atualizar Projeto Órbita.command" <<EOF
#!/bin/bash
curl -fsSL $URL | bash
EOF
chmod +x "$HOME/Desktop/Projeto Órbita.command" "$HOME/Desktop/Atualizar Projeto Órbita.command"
ok "Atalhos na Mesa"
open "obsidian://open?path=$("$PY" -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "$COFRE")" 2>/dev/null
printf "\n\033[32m   Projeto Órbita instalado.\033[0m\n\n"
echo "   1. Obsidian: o cofre abre na página 'Comece aqui'. Deixe o plugin principal 'Bases' ligado."
echo "   2. Clique em 'Projeto Órbita' na Mesa. Faça login no Claude, confie na pasta e diga oi ao Maestro."
echo "      (No app do Claude: aba Code > abrir a pasta Documentos/Projeto-Orbita.)"
echo "   3. Para atualizar: 'Atualizar Projeto Órbita' na Mesa."
