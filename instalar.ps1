# Instalador do Projeto Órbita (Windows 10/11)
# Uso (PowerShell): irm https://raw.githubusercontent.com/projeto-orbita/instalador/main/instalar.ps1 | iex
# Rodar de novo atualiza. Não apaga nada da sua agência.

function Install-ProjetoOrbita {
  # ===== Configuração do vendedor (troque aqui se mudar) =====
  $Org        = "projeto-orbita"          # organização no GitHub
  $Repo       = "orbita"                  # repositório privado do produto
  $UrlInstal  = "https://raw.githubusercontent.com/$Org/instalador/main/instalar.ps1"
  # ===========================================================
  $ErrorActionPreference = "Continue"
  $Docs  = [Environment]::GetFolderPath("MyDocuments")
  $Fonte = Join-Path $HOME ".projeto-orbita\fonte"
  $Cofre = Join-Path $Docs "Projeto-Orbita"
  $Midia = Join-Path $Docs "Projeto-Orbita-Estudio"

  function Titulo($t) { Write-Host ""; Write-Host "==  $t" -ForegroundColor Cyan }
  function Ok($t)     { Write-Host "    ok  $t" -ForegroundColor Green }
  function Aviso($t)  { Write-Host "    !   $t" -ForegroundColor Yellow }
  function Tem($c)    { [bool](Get-Command $c -ErrorAction SilentlyContinue) }
  function AtualizarPath { $env:Path = [Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [Environment]::GetEnvironmentVariable("Path","User") + ";" + (Join-Path $HOME ".local\bin") }
  function InstalarPacote($id, $nome) {
    Write-Host "    instalando $nome..."
    winget install -e --id $id --silent --accept-source-agreements --accept-package-agreements | Out-Null
    AtualizarPath
  }

  function Show-OrbitaTela([string]$Linha) {
    try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch {}
    $tela = @(
    ,@('  ● |Yellow','MISSÃO 01|Yellow','                                            |White','INSÍGNIA DE MISSÃO|DarkGray')
    ,@('  ──────────────────────────────────────────────────────────────────────────|DarkBlue')
    ,@('   |White','          |White','▄▄███▄▄|Blue','          |White','    |White','+|DarkYellow','                    |White','.|DarkGray','              |White','+|DarkYellow')
    ,@('   |White','        |White','▀|Blue|White','████|White','▀|Blue|White','████|Blue','▀|Blue|DarkBlue')
    ,@('   |White','   |White','▄▄▄▄|DarkYellow','█|Blue','██████|White','████|Blue','▀|DarkBlue|Blue','█|DarkBlue','▄▄▄▄|DarkYellow','   |White','    |White','S E J A   B E M - V I N D O   A O|White')
    ,@('   |White','▄|Yellow','▀▀▀|DarkYellow|Yellow','▀|DarkYellow',' |White','██|Blue','▀|White|Blue','███|White','▀|White|Blue','██████|Blue','██|DarkBlue',' |White','▀|DarkYellow','▀▀▀|DarkYellow|Yellow','▄|Yellow','    |White','█▀▀▀▄ █▀▀▀▄ ▄▀▀▀▄   ▀█▀ █▀▀▀▀ ▀▀█▀▀ ▄▀▀▀▄|Yellow')
    ,@('   |White',' |White','▀▀██▄|Yellow','▀▀▀▀▀▀|Blue|Yellow','███|Blue','▀▀▀▀|Blue|Yellow','▀▀|DarkBlue|Yellow','▄██▀▀|Yellow',' |White','    |White','█▄▄▄▀ █▄▄▄▀ █   █    █  █▄▄▄    █   █   █|Yellow')
    ,@('   |White','       |White','▀|Yellow','▀▀▀▀▀▀▀▀▀|Yellow|Blue','▀▀|Yellow|DarkBlue','▀|Yellow','       |White','    |White','█     █ ▀▄  █   █ █  █  █       █   █   █|Yellow')
    ,@('   |White','        |White','▀|Blue','▀█|DarkBlue','▀▀▀▀▀|Blue|DarkBlue','█▀▀|DarkBlue','        |White','    |White','▀     ▀   ▀  ▀▀▀   ▀▀   ▀▀▀▀▀   ▀    ▀▀▀ |Yellow')
    ,@('   |White','            |White','▀▀▀|DarkBlue','            |White','    |White','                              |White','.|DarkGray','         |White','+|DarkYellow')
    ,@()
    ,@('   |White','      |White','██|Yellow','█|DarkYellow')
    ,@('   |White','    |White','██|Yellow','█▀▀|DarkYellow')
    ,@('   |White','    |White','▀▀▀|DarkYellow')
    ,@('   |White','  |White','██████|Yellow','█|DarkYellow','   |White','████████|Yellow','█|DarkYellow','   |White','████████|Yellow','█|DarkYellow','   |White','██████████|Yellow','█|DarkYellow',' |White','██████████|Yellow','█|DarkYellow','   |White','██████|Yellow','█|DarkYellow')
    ,@('   |White','██|Yellow','█▀▀▀▀▀|DarkYellow','██|Yellow','█|DarkYellow',' |White','██|Yellow','█▀▀▀▀▀|DarkYellow','██|Yellow','█|DarkYellow',' |White','██|Yellow','█▀▀▀▀▀|DarkYellow','██|Yellow','█|DarkYellow',' |White','▀▀▀▀|DarkYellow','██|Yellow','█▀▀▀▀|DarkYellow',' |White','▀▀▀▀|DarkYellow','██|Yellow','█▀▀▀▀|DarkYellow',' |White','██|Yellow','█▀▀▀▀▀|DarkYellow','██|Yellow','█|DarkYellow')
    ,@('   |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow',' |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow',' |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow','         |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow')
    ,@('   |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow',' |White','████████|Yellow','█▀▀|DarkYellow',' |White','████████|Yellow','█▀▀|DarkYellow','     |White','██|Yellow','█|DarkYellow','         |White','██|Yellow','█|DarkYellow','     |White','██████████|Yellow','█|DarkYellow')
    ,@('   |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow',' |White','██|Yellow','█▀|DarkYellow','██|Yellow','█▀▀|DarkYellow','   |White','██|Yellow','█▀▀▀▀▀|DarkYellow','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow','         |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█▀▀▀▀▀|DarkYellow','██|Yellow','█|DarkYellow')
    ,@('   |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow',' |White','██|Yellow','█|DarkYellow',' |White','▀▀|DarkYellow','██|Yellow','█|DarkYellow','   |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow','         |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow')
    ,@('   |White','▀▀|DarkYellow','██████|Yellow','█▀▀|DarkYellow',' |White','██|Yellow','█|DarkYellow','   |White','▀▀|DarkYellow','██|Yellow','█|DarkYellow',' |White','████████|Yellow','█▀▀|DarkYellow',' |White','██████████|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow','     |White','██|Yellow','█|DarkYellow')
    ,@('   |White','  |White','▀▀▀▀▀▀▀|DarkYellow','   |White','▀▀▀|DarkYellow','     |White','▀▀▀|DarkYellow',' |White','▀▀▀▀▀▀▀▀▀|DarkYellow','   |White','▀▀▀▀▀▀▀▀▀▀▀|DarkYellow','     |White','▀▀▀|DarkYellow','     |White','▀▀▀|DarkYellow','     |White','▀▀▀|DarkYellow')
    ,@('   .      +          .        +            .         +        .|DarkGray')
    ,@('  ──────────────────────────────────────────────────────────────────────────|DarkBlue')
    )
    $V = $false; try { $V = [bool]$Host.UI.SupportsVirtualTerminal } catch {}
    $e = [char]27
    $rgb = @{ 'Yellow'='242;179;61'; 'DarkYellow'='192;87;15'; 'Blue'='123;140;255'; 'DarkBlue'='59;46;143'; 'White'='244;236;216'; 'DarkGray'='110;106;130' }
    Write-Host ""
    foreach ($l in $tela) {
      foreach ($s in $l) {
        $p = $s.Split('|'); if (-not $p[0]) { continue }
        if ($V) {
          $c = "$e[38;2;" + $rgb[$p[1]] + "m"; if ($p.Count -gt 2) { $c += "$e[48;2;" + $rgb[$p[2]] + "m" }
          Write-Host ($c + $p[0] + "$e[0m") -NoNewline
        } elseif ($p.Count -gt 2) { Write-Host $p[0] -ForegroundColor $p[1] -BackgroundColor $p[2] -NoNewline }
        else { Write-Host $p[0] -ForegroundColor $p[1] -NoNewline }
      }
      Write-Host ""
    }
    Write-Host ""
    if ($V) { Write-Host ("   $e[38;2;242;179;61m► $e[38;2;244;236;216m" + $Linha + "$e[0m") } else { Write-Host "   ► " -ForegroundColor Yellow -NoNewline; Write-Host $Linha -ForegroundColor White }
    Write-Host ""
  }
  Clear-Host
  Show-OrbitaTela "INSTALAÇÃO   CERCA DE 15 MINUTOS   NÃO FECHE ESTA JANELA"

  # Licença de Uso (aceite obrigatório, registrado com data, computador e conta do GitHub)
  $AceiteArq = Join-Path $HOME ".projeto-orbita\aceite-licenca.txt"
  Titulo "Licença de Uso do Projeto Órbita (versão 1.0)"
  if (Test-Path $AceiteArq) {
    Ok "Licença de Uso já aceita neste computador"
  } else {
    Write-Host "    Resumo:"
    Write-Host "    - Uso para a SUA agência, em até 2 computadores. Pessoal e intransferível."
    Write-Host "    - Proibido revender, compartilhar, publicar ou passar o acesso a terceiros."
    Write-Host "    - O que você criar com o Projeto Órbita é seu e dos seus clientes."
    Write-Host "    - Requer assinatura paga do Claude (plano Max recomendado). Sem garantia de resultado comercial."
    Write-Host "    - Arrependimento em até 7 dias. Com reembolso, o acesso é retirado."
    Write-Host "    Licença completa: https://github.com/$Org/instalador/blob/main/LICENCA.md"
    Write-Host ""
    $r = Read-Host "    Digite ACEITO para aceitar a Licença de Uso e continuar"
    if ($r.Trim().ToUpper() -ne "ACEITO") { Aviso "Instalação cancelada: a Licença de Uso não foi aceita."; return }
    New-Item -ItemType Directory -Force -Path (Split-Path $AceiteArq) | Out-Null
    $AceiteData = Get-Date -Format "yyyy-MM-dd HH:mm"
    [IO.File]::WriteAllText($AceiteArq, "versao=1.0`ndata=$AceiteData`ncomputador=$env:COMPUTERNAME`n", (New-Object Text.UTF8Encoding $false))
    Ok "Licença de Uso aceita em $AceiteData"
  }

  # 1. Ferramentas
  Titulo "1/6  Ferramentas do computador"
  if (-not (Tem "winget")) {
    Aviso "O Windows não tem o 'winget'. Instale o 'Instalador de Aplicativo' pela Microsoft Store e rode este comando de novo."
    Start-Process "ms-windows-store://pdp/?productid=9NBLGGH4NNS1"; return
  }
  AtualizarPath
  if (-not (Tem "git"))    { InstalarPacote "Git.Git" "Git" }                 ; if (Tem "git")    { Ok "Git" }
  if (-not (Tem "gh"))     { InstalarPacote "GitHub.cli" "GitHub CLI" }       ; if (Tem "gh")     { Ok "GitHub CLI" }
  if (-not (Tem "py"))     { InstalarPacote "Python.Python.3.12" "Python" }   ; if (Tem "py")     { Ok "Python" }
  if (-not (Tem "ffmpeg")) { InstalarPacote "Gyan.FFmpeg" "FFmpeg (vídeo)" }  ; if (Tem "ffmpeg") { Ok "FFmpeg" } else { Aviso "FFmpeg aparece depois de reiniciar o computador." }
  if (-not (Tem "node"))   { InstalarPacote "OpenJS.NodeJS.LTS" "Node.js" }   ; if (Tem "node")   { Ok "Node.js" }
  if (-not (Tem "claude")) { InstalarPacote "Anthropic.ClaudeCode" "Claude Code" } ; if (Tem "claude") { Ok "Claude Code" }
  $obs = Join-Path $env:LOCALAPPDATA "Programs\Obsidian\Obsidian.exe"
  if (-not (Test-Path $obs)) { InstalarPacote "Obsidian.Obsidian" "Obsidian" } ; if (Test-Path $obs) { Ok "Obsidian" }
  $appClaude = Join-Path $env:LOCALAPPDATA "AnthropicClaude"
  if (-not (Test-Path $appClaude)) {
    InstalarPacote "Anthropic.Claude" "app do Claude"
    if (-not (Test-Path $appClaude)) { Aviso "Se o app do Claude não instalou, baixe em claude.ai/download (opcional: o atalho do Projeto Órbita já funciona sem ele)." }
  } else { Ok "app do Claude" }
  foreach ($c in "git","gh","py") { if (-not (Tem $c)) { Aviso "Não encontrei '$c'. Feche esta janela, abra o PowerShell de novo e cole o mesmo comando."; return } }

  # 2. GitHub
  Titulo "2/6  Entrar no GitHub"
  gh auth status 2>$null | Out-Null
  if ($LASTEXITCODE -ne 0) {
    Write-Host "    Vai abrir o navegador. Copie o código que aparecer aqui, cole no GitHub e autorize."
    gh auth login --hostname github.com --git-protocol https --web
  }
  $Usuario = (gh api user --jq .login 2>$null)
  if (-not $Usuario) { Aviso "Não consegui entrar no GitHub. Rode o comando de novo."; return }
  Ok "GitHub: $Usuario"
  if (-not (Select-String -Path $AceiteArq -Pattern "^github=" -Quiet)) { Add-Content -Path $AceiteArq -Value "github=$Usuario" -Encoding UTF8 }

  # 3. Licença (acesso ao repositório)
  Titulo "3/6  Licença do Projeto Órbita"
  function AceitarConvite {
    $lista = (gh api user/repository_invitations 2>$null | Out-String) | ConvertFrom-Json
    foreach ($i in @($lista)) { if ($i.repository.full_name -eq "$Org/$Repo") { gh api -X PATCH "user/repository_invitations/$($i.id)" 2>$null | Out-Null; Ok "Convite aceito" } }
  }
  function TemAcesso { gh api "repos/$Org/$Repo" --silent 2>$null; return ($LASTEXITCODE -eq 0) }
  AceitarConvite
  if (-not (TemAcesso)) {
    $abertos = (gh issue list -R "$Org/instalador" --author $Usuario --state open --json number 2>$null | Out-String) | ConvertFrom-Json
    if (@($abertos).Count -eq 0 -or -not $abertos) {
      $aceiteTxt = (Get-Content $AceiteArq | Where-Object { $_ -like "data=*" }) -replace "data=",""
      $corpo = "Pedido de licença do Projeto Órbita.`n`nUsuário do GitHub: **$Usuario**`n`nLicença de Uso v1.0 aceita na instalação em $aceiteTxt.`n`nPara liberar, comente **liberar** neste pedido (ou adicione o rótulo liberar)."
      gh issue create -R "$Org/instalador" --title "Pedido de acesso: $Usuario" --body $corpo 2>$null | Out-Null
      if ($LASTEXITCODE -eq 0) { Ok "Pedido de acesso enviado (usuário $Usuario)" } else { Aviso "Não consegui enviar o pedido. Rode o comando de novo." ; return }
    } else { Ok "Seu pedido de acesso já está enviado (usuário $Usuario)" }
    Write-Host ""
    Write-Host "    Aguardando a aprovação da sua licença." -ForegroundColor Yellow
    Write-Host "    Assim que for aprovada, a instalação continua sozinha. Pode deixar esta janela aberta."
    Write-Host "    (Se precisar fechar, cole o mesmo comando depois: ele continua de onde parou.)"
    $inicio = Get-Date
    while (-not (TemAcesso)) {
      Start-Sleep -Seconds 20
      AceitarConvite
      Write-Host -NoNewline "."
      if (((Get-Date) - $inicio).TotalHours -ge 4) { Write-Host ""; Aviso "Ainda aguardando. Feche e cole o comando mais tarde."; return }
    }
    Write-Host ""
  }
  Ok "Licença liberada"

  # 4. Baixar ou atualizar
  Titulo "4/6  Baixando o Projeto Órbita"
  if (Test-Path (Join-Path $Fonte ".git")) {
    git -c credential.helper= -c "credential.helper=!gh auth git-credential" -C $Fonte pull --ff-only
  } else {
    New-Item -ItemType Directory -Force -Path (Split-Path $Fonte) | Out-Null
    git -c credential.helper= -c "credential.helper=!gh auth git-credential" clone "https://github.com/$Org/$Repo.git" $Fonte
  }
  if (-not (Test-Path (Join-Path $Fonte "Projeto-Orbita\CLAUDE.md"))) { Aviso "O download não terminou. Confira a internet e rode de novo."; return }
  $novo = -not (Test-Path (Join-Path $Cofre "CLAUDE.md"))
  if ($novo) {
    New-Item -ItemType Directory -Force -Path $Cofre | Out-Null
    Copy-Item (Join-Path $Fonte "Projeto-Orbita\*") $Cofre -Recurse -Force
    Ok "Cofre criado em $Cofre"
  } else {
    py (Join-Path $Fonte "Projeto-Orbita\instalacao\atualizar.py") (Join-Path $Fonte "Projeto-Orbita") $Cofre
    Ok "Cofre atualizado (seus clientes, cérebro e tarefas foram preservados)"
  }
  $VersaoArq = Join-Path $Cofre "sistema\versao.md"
  if (Test-Path $VersaoArq) {
    $m = Select-String -Path $VersaoArq -Pattern '\*\*Projeto Órbita\*\* ([0-9][^ ]*)' | Select-Object -First 1
    if ($m) { $Versao = $m.Matches[0].Groups[1].Value; Ok "Versão do Projeto Órbita: $Versao" }
  }
  # Registro da licença no cofre (fica com a agência; a atualização não mexe)
  $RegLic = Join-Path $Cofre "agencia\licenca.md"
  if (-not (Test-Path $RegLic) -or (Select-String -Path $RegLic -Pattern "titular_github: pendente" -Quiet)) {
    $l = @{}; Get-Content $AceiteArq | ForEach-Object { $k,$v = $_ -split "=",2; $l[$k] = $v }
    $txt = "---`ntipo: licenca`nproduto: Projeto Órbita`nversao_licenca: $($l['versao'])`ntitular_github: $($l['github'])`naceite_em: $($l['data'])`ncomputador: $($l['computador'])`n---`n`n# Licença deste cofre`n`nEste Projeto Órbita está licenciado para a conta do GitHub **$($l['github'])**, com aceite da Licença de Uso v$($l['versao']) em $($l['data']). Uso pessoal e intransferível, para uma agência, em até 2 computadores. Texto completo: [[LICENCA]].`n"
    [IO.File]::WriteAllText($RegLic, $txt, (New-Object Text.UTF8Encoding $false))
  }
  $MidiaAntiga = Join-Path $Docs "Projeto-Orbita-Midia"
  if ((Test-Path $MidiaAntiga) -and -not (Test-Path $Midia)) { Rename-Item $MidiaAntiga "Projeto-Orbita-Estudio"; Ok "Pasta de mídia renomeada para Projeto-Orbita-Estudio (nada foi apagado)" }
  if (-not (Test-Path (Join-Path $Midia "_modelo"))) { New-Item -ItemType Directory -Force -Path $Midia | Out-Null; Copy-Item (Join-Path $Fonte "Projeto-Orbita-Estudio\*") $Midia -Recurse -Force; Ok "Pasta do Estúdio criada em $Midia" }

  # 5. Componentes (Python, navegador dos posts, transcrição)
  Titulo "5/6  Componentes (pode demorar alguns minutos)"
  py -m pip install --upgrade pip --quiet
  py -m pip install playwright faster-whisper pillow pyyaml --quiet
  py -m pip install mediapipe opencv-python numpy --quiet 2>$null
  py -m playwright install chromium
  py (Join-Path $Cofre "instalacao\sincronizar.py")
  Ok "Agentes, skills e permissões prontos"

  # 6. Obsidian e atalhos
  Titulo "6/6  Obsidian e atalhos"
  $cfgDir = Join-Path $env:APPDATA "obsidian"; $cfg = Join-Path $cfgDir "obsidian.json"
  if (Get-Process -Name "Obsidian" -ErrorAction SilentlyContinue) {
    Aviso "O Obsidian está aberto: feche e, no próximo passo, use 'Abrir pasta como cofre' > Documentos\Projeto-Orbita."
  } else {
    try {
      New-Item -ItemType Directory -Force -Path $cfgDir | Out-Null
      $dados = if (Test-Path $cfg) { Get-Content $cfg -Raw | ConvertFrom-Json } else { [pscustomobject]@{ vaults = [pscustomobject]@{} } }
      if (-not $dados.vaults) { $dados | Add-Member -NotePropertyName vaults -NotePropertyValue ([pscustomobject]@{}) -Force }
      $ja = $false; foreach ($p in $dados.vaults.PSObject.Properties) { if ($p.Value.path -eq $Cofre) { $ja = $true } }
      if (-not $ja) {
        $id = -join ((48..57) + (97..102) | Get-Random -Count 16 | ForEach-Object { [char]$_ })
        $ts = [DateTimeOffset]::Now.ToUnixTimeMilliseconds()
        $dados.vaults | Add-Member -NotePropertyName $id -NotePropertyValue ([pscustomobject]@{ path = $Cofre; ts = $ts; open = $true })
        [IO.File]::WriteAllText($cfg, ($dados | ConvertTo-Json -Depth 6), (New-Object Text.UTF8Encoding $false))
      }
      Ok "Cofre registrado no Obsidian"
    } catch { Aviso "Não deu para registrar o cofre sozinho; no Obsidian use 'Abrir pasta como cofre' > Documentos\Projeto-Orbita." }
  }
  $ws = New-Object -ComObject WScript.Shell
  $Icones = Join-Path $Cofre "instalacao\icones"
  foreach ($pasta in @([Environment]::GetFolderPath("Desktop"), [Environment]::GetFolderPath("Programs"))) {
    $a = $ws.CreateShortcut((Join-Path $pasta "Projeto Órbita.lnk"))
    $a.TargetPath = "powershell.exe"; $a.Arguments = "-NoExit -ExecutionPolicy Bypass -File `"$Cofre\instalacao\abrir-orbita.ps1`""; $a.WorkingDirectory = $Cofre
    $a.Description = "Abrir o Maestro do Projeto Órbita"
    if (Test-Path "$Icones\orbita.ico") { $a.IconLocation = "$Icones\orbita.ico,0" }
    $a.Save()
    $b = $ws.CreateShortcut((Join-Path $pasta "Atualizar Projeto Órbita.lnk"))
    $b.TargetPath = "powershell.exe"; $b.Arguments = "-NoExit -ExecutionPolicy Bypass -Command `"irm $UrlInstal | iex`""
    $b.Description = "Baixar a versão mais nova do Projeto Órbita"
    if (Test-Path "$Icones\orbita-atualizar.ico") { $b.IconLocation = "$Icones\orbita-atualizar.ico,0" }
    $b.Save()
  }
  Ok "Atalhos 'Projeto Órbita' e 'Atualizar Projeto Órbita' na área de trabalho e no menu Iniciar"
  if (Test-Path $obs) { Start-Process ("obsidian://open?path=" + [uri]::EscapeDataString($Cofre)) }

  Write-Host ""
  Write-Host "   +-------------------------------------------+" -ForegroundColor Green
  Write-Host "   |   Projeto Órbita instalado.               |" -ForegroundColor Green
  if ($Versao) { Write-Host ("   |   Versão " + $Versao.PadRight(33) + "|") -ForegroundColor Green }
  Write-Host "   +-------------------------------------------+" -ForegroundColor Green
  Write-Host ""
  Write-Host "   Próximos passos:"
  Write-Host "   1. Obsidian: o cofre Projeto-Orbita abre na página 'Comece aqui'."
  Write-Host "      Em Configurações > Plugins principais, deixe 'Bases' ligado."
  Write-Host "   2. Clique no atalho 'Projeto Órbita' da área de trabalho."
  Write-Host "      Na primeira vez, faça login no Claude e confirme que confia na pasta."
  Write-Host "      Aparece 'Seja bem-vindo ao Projeto Órbita'. Diga oi ao Maestro."
  Write-Host "      (No app do Claude: aba Code > abrir a pasta Documentos\Projeto-Orbita.)"
  Write-Host "   3. Para atualizar no futuro: atalho 'Atualizar Projeto Órbita'."
  Write-Host ""
}
Install-ProjetoOrbita
