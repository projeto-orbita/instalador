# Projeto Órbita: instalação

Seja bem-vindo ao Projeto Órbita. Este guia leva cerca de 15 minutos e você faz uma vez só. No fim, você terá o Maestro e a equipe de agentes no Claude, e o cofre do Projeto Órbita aberto no Obsidian.

## Antes de começar

Você precisa de:

1. **Computador** com Windows 10 ou 11, ou Mac, com uns 5 GB livres e internet.
2. **Plano pago do Claude**, de preferência o **Max**. O plano gratuito não inclui o Claude Code, e em planos menores os limites de uso podem interromper trabalhos longos. Assine em [claude.ai](https://claude.ai).
3. **Conta no GitHub** (gratuita). É por ela que a sua licença é liberada e que as atualizações chegam. Se ainda não tem, crie em [github.com/signup](https://github.com/signup) e confirme o e-mail.

Você **não** precisa instalar mais nada antes: o instalador cuida do resto (Git, Python, FFmpeg, Obsidian, Claude Code e o navegador dos posts).

---

## Passo 1. Abrir o terminal

**Windows**
1. Aperte as teclas **Windows + X**.
2. Clique em **Terminal** (ou **Windows PowerShell**).
3. Confira se a linha começa com `PS C:\`. Se não começar com `PS`, digite `powershell` e aperte Enter.

**Mac**
1. Aperte **Command + Espaço**, digite **Terminal** e aperte Enter.

## Passo 2. Abrir o instalador

**Jeito mais fácil:** baixe e clique duas vezes em `Instalar Projeto Orbita (Windows).cmd` (no Mac, cole o comando abaixo no Terminal: o Mac bloqueia arquivos de comando baixados e diz que estão "danificados"). No Windows, se aparecer "O Windows protegeu o computador", clique em **Mais informações** > **Executar assim mesmo**.

**Ou cole o comando** (copie daqui do GitHub, nunca de um PDF):

**Windows** (copie a linha inteira, cole com o botão direito do mouse e aperte Enter):

```powershell
irm https://raw.githubusercontent.com/projeto-orbita/instalador/main/instalar.ps1 | iex
```

**Mac**:

```bash
curl -fsSL https://raw.githubusercontent.com/projeto-orbita/instalador/main/instalar.sh | bash
```

Vai aparecer **"Seja bem-vindo ao Projeto Órbita"** e o instalador começa. Na etapa 1 ele instala as ferramentas: pode demorar e o Windows pode pedir para você confirmar algumas instalações. Clique em **Sim**.

> Se aparecer "Não encontrei 'git'" ou parecido, feche a janela, abra o terminal de novo e cole o mesmo comando. Ele continua de onde parou.

## Passo 2b. Aceitar a Licença de Uso

Antes de instalar, o instalador mostra o resumo da [Licença de Uso](LICENCA.md). Leia e digite **ACEITO** para continuar. O aceite fica registrado com a data, o computador e a sua conta do GitHub. Veja também os [Termos de Venda](TERMOS-DE-VENDA.md).

## Passo 3. Entrar no GitHub

Na etapa 2, o instalador mostra um **código de 8 letras** e abre o navegador:

1. Faça login no GitHub (se ainda não estiver).
2. Cole o código que apareceu no terminal e clique em **Continue**.
3. Clique em **Authorize github**.
4. Volte ao terminal: vai aparecer `ok  GitHub: seu-usuario`.

## Passo 4. Liberar a sua licença

Na etapa 3, o instalador confere se a sua licença já está liberada.

Se ainda não estiver, ele **envia sozinho o seu pedido de acesso** (com o seu usuário do GitHub) para o time do Projeto Órbita e mostra **"Aguardando a aprovação da sua licença"**.

1. Deixe a janela aberta.
2. Assim que a licença for aprovada, o instalador aceita o acesso e **continua sozinho** (em até 1 minuto). Você também recebe um e-mail do GitHub avisando.
3. Se precisar fechar, cole o mesmo comando do Passo 2 depois: ele continua de onde parou.

## Passo 5. Deixe terminar

Nas etapas 4, 5 e 6 o instalador:
- baixa o Projeto Órbita e cria duas pastas em **Documentos**: `Projeto-Orbita` (o cofre, com tudo da sua agência) e `Projeto-Orbita-Estudio` (vídeos, fotos e exportações);
- instala os componentes de vídeo e do navegador dos posts (alguns minutos);
- registra o cofre no Obsidian e cria dois atalhos na área de trabalho: **Projeto Órbita** e **Atualizar Projeto Órbita**.

No fim aparece **"Projeto Órbita instalado."**

> Se você usa OneDrive ou iCloud na pasta Documentos, clique com o botão direito nas duas pastas e escolha **"Sempre manter neste dispositivo"** para os vídeos não ficarem só na nuvem.

## Passo 6. Abrir o cofre no Obsidian

O instalador já abre o Obsidian no cofre **Projeto-Orbita**. Se não abrir sozinho:

1. Abra o **Obsidian**.
2. Na tela inicial, clique em **Abrir pasta como cofre** (Open folder as vault).
3. Escolha **Documentos > Projeto-Orbita** e clique em **Selecionar pasta**.

Depois, uma vez só:

1. Clique na engrenagem (**Configurações**, canto inferior esquerdo).
2. Vá em **Plugins principais** (Core plugins) e confira se **Bases** está **ligado**. É ele que mostra os painéis de Tarefas, Clientes, Equipe e Acervo.
3. Feche as configurações e abra a nota **Comece aqui** (painel da esquerda).

O que você vai usar no Obsidian:

| Nota ou painel | Para quê |
|---|---|
| **Comece aqui** | o que pedir ao Maestro |
| **Tarefas** | o quadro de tarefas (abertas, esperando por você, feitas) |
| **Clientes** | a carteira, com Instagram, Google e nota de presença de cada cliente |
| **Acervo** | tudo o que a sua agência já entregou, usado como referência para os próximos clientes |
| **Cérebro** | o que o sistema aprendeu sobre a sua agência |

> Dica: no Obsidian, as pastas que começam com ponto (como `.claude`) ficam escondidas. É normal: são as configurações internas dos agentes.

## Passo 7. Falar com o Maestro pela primeira vez

**Pelo atalho (recomendado para o primeiro acesso)**
1. Clique duas vezes no atalho **Projeto Órbita** da área de trabalho.
2. Na primeira vez, o Claude pede login: escolha **Claude account** (sua assinatura) e confirme no navegador.
3. Ele pergunta se você confia nesta pasta: escolha **Sim**. Sem isso os agentes não funcionam.
4. Aparece **"Seja bem-vindo ao Projeto Órbita"**. Digite **oi** e aperte Enter.

**Pelo app do Claude**
1. Abra o app do Claude e vá na aba **Code**.
2. Escolha a pasta **Documentos > Projeto-Orbita**.
3. Digite **oi**. O Maestro responde com **"Seja bem-vindo ao Projeto Órbita."**

Na primeira conversa o Maestro configura a sua agência em poucas perguntas (nome, serviços, voz, crédito no rodapé dos sites). Depois é só pedir: "cliente novo: @perfil", "site do @perfil", "roteiro de VSL de 8 minutos", "posts de janeiro".

## Atualizações

Quando sair uma versão nova, clique no atalho **Atualizar Projeto Órbita**. Ele baixa a novidade e troca só os arquivos do sistema. **Nunca mexe** na sua agência: clientes, cérebro, acervo, tarefas e mídia ficam como estão, e a versão anterior fica guardada em `sistema/versoes/`.

## Problemas comuns

| Aconteceu | O que fazer |
|---|---|
| "irm não é reconhecido" | Você está no Prompt de Comando, não no PowerShell. Digite `powershell`, Enter, e cole de novo. |
| O Windows bloqueou o script | Cole antes: `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` e confirme com S. |
| "Aguardando a aprovação" demorou | A aprovação é feita pelo time do Projeto Órbita. Fale com o suporte informando o seu usuário do GitHub. |
| `claude` não é reconhecido | Feche e abra o terminal (ou reinicie o computador) e clique no atalho de novo. |
| O Obsidian não mostra os painéis | Ligue o plugin principal **Bases** (Passo 6). |
| Vídeos não processam | Reinicie o computador depois da instalação (o FFmpeg só aparece depois). |
| Mudei de computador | Instale de novo com o mesmo usuário do GitHub e copie as pastas `Projeto-Orbita` e `Projeto-Orbita-Estudio` do computador antigo para Documentos antes de rodar. |

## Suporte

Fale com o suporte pelo contato informado na sua compra, sempre com o seu usuário do GitHub.
