#!/usr/bin/env python3
"""Licenças do Projeto Órbita: liberação automática para quem comprou.

- Venda aprovada (evento "venda", enviado pelo n8n): guarda o código da compra em COMPRADORES.
- Reembolso, chargeback ou cancelamento: tira o código e o acesso de quem o usou.
- Pedido de acesso (issue aberta ou editada pelo instalador): se o código da compra estiver em COMPRADORES
  e ainda não tiver sido usado, convida o autor com permissão de leitura, registra em LICENCAS_ATIVAS e fecha.
Código da compra = primeiros 16 caracteres do SHA-256 do e-mail da compra (minúsculo, sem espaços).
"""
import json, os, re, sys, urllib.request, urllib.error

ORG, PRODUTO, INSTALADOR = "projeto-orbita", "orbita", "instalador"
TOKEN = os.environ["GH_TOKEN"]
API = "https://api.github.com"

def api(metodo, caminho, corpo=None, ok404=False):
    req = urllib.request.Request(API + caminho, method=metodo, data=json.dumps(corpo).encode() if corpo is not None else None,
                                 headers={"Authorization": f"Bearer {TOKEN}", "Accept": "application/vnd.github+json",
                                          "X-GitHub-Api-Version": "2022-11-28", "User-Agent": "projeto-orbita"})
    try:
        with urllib.request.urlopen(req) as r:
            txt = r.read().decode()
            return json.loads(txt) if txt else {}
    except urllib.error.HTTPError as e:
        if e.code == 404 and ok404: return None
        raise SystemExit(f"Erro {e.code} em {metodo} {caminho}: {e.read().decode()[:300]}")

def ler(nome):
    v = api("GET", f"/repos/{ORG}/{INSTALADOR}/actions/variables/{nome}", ok404=True)
    return [l.strip() for l in (v or {}).get("value", "").splitlines() if l.strip() and l.strip() != "-"]

def gravar(nome, linhas):
    valor = "\n".join(linhas) or "-"
    if api("GET", f"/repos/{ORG}/{INSTALADOR}/actions/variables/{nome}", ok404=True) is None:
        api("POST", f"/repos/{ORG}/{INSTALADOR}/actions/variables", {"name": nome, "value": valor})
    else:
        api("PATCH", f"/repos/{ORG}/{INSTALADOR}/actions/variables/{nome}", {"name": nome, "value": valor})

def comentar(num, texto): api("POST", f"/repos/{ORG}/{INSTALADOR}/issues/{num}/comments", {"body": texto})
def rotular(num, rotulo): api("POST", f"/repos/{ORG}/{INSTALADOR}/issues/{num}/labels", {"labels": [rotulo]})

def tirar_acesso(usuario):
    api("DELETE", f"/repos/{ORG}/{PRODUTO}/collaborators/{usuario}", ok404=True)
    for c in api("GET", f"/repos/{ORG}/{PRODUTO}/invitations?per_page=100") or []:
        if c.get("invitee", {}).get("login", "").lower() == usuario.lower():
            api("DELETE", f"/repos/{ORG}/{PRODUTO}/invitations/{c['id']}")

def processar_pedidos():
    compradores = set(ler("COMPRADORES"))
    ativas = ler("LICENCAS_ATIVAS")
    usados = {l.split()[0]: l.split()[1] for l in ativas if len(l.split()) >= 2}
    issues = api("GET", f"/repos/{ORG}/{INSTALADOR}/issues?state=open&per_page=100") or []
    for i in issues:
        if "pull_request" in i or not i["title"].startswith("Pedido de acesso"): continue
        num, autor = i["number"], i["user"]["login"]
        rotulos = [r["name"] for r in i.get("labels", [])]
        m = re.search(r"C[oó]digo da compra:\s*`?([0-9a-f]{16})`?", i.get("body") or "")
        if not m:
            continue
        codigo = m.group(1)
        if codigo in compradores and codigo not in usados:
            api("PUT", f"/repos/{ORG}/{PRODUTO}/collaborators/{autor}", {"permission": "pull"})
            ativas.append(f"{codigo} {autor}"); usados[codigo] = autor
            gravar("LICENCAS_ATIVAS", ativas)
            comentar(num, "Licença liberada automaticamente. O instalador continua sozinho em até 1 minuto. Bom trabalho com o Projeto Órbita!")
            api("PATCH", f"/repos/{ORG}/{INSTALADOR}/issues/{num}", {"state": "closed"})
            api("PUT", f"/repos/{ORG}/{INSTALADOR}/issues/{num}/lock", {})
            print(f"liberado: {autor}")
        elif codigo in usados and usados[codigo].lower() != autor.lower():
            if "revisar" not in rotulos:
                comentar(num, "Este código de compra já foi usado em outra conta do GitHub. O suporte vai conferir e responder aqui.")
                rotular(num, "revisar")
        elif codigo not in compradores and "aguardando-compra" not in rotulos:
            comentar(num, "Ainda não encontramos a compra com esse e-mail. Se você acabou de comprar, aguarde: conferimos de novo a cada 15 minutos e a instalação continua sozinha assim que a compra aparecer. Se o e-mail estiver errado, rode o comando de instalação de novo e digite o e-mail certo.")
            rotular(num, "aguardando-compra")

def venda(acao, codigo):
    if not re.fullmatch(r"[0-9a-f]{16}", codigo or ""): raise SystemExit("código inválido")
    compradores = ler("COMPRADORES")
    if acao == "aprovada":
        if codigo not in compradores: compradores.append(codigo); gravar("COMPRADORES", compradores)
        print("compra registrada")
    elif acao in ("reembolso", "chargeback", "cancelada"):
        if codigo in compradores: compradores.remove(codigo); gravar("COMPRADORES", compradores)
        ativas = ler("LICENCAS_ATIVAS"); resto = []
        for l in ativas:
            p = l.split()
            if p and p[0] == codigo and len(p) > 1: tirar_acesso(p[1]); print(f"acesso removido: {p[1]}")
            else: resto.append(l)
        if resto != ativas: gravar("LICENCAS_ATIVAS", resto)
    else:
        raise SystemExit(f"ação desconhecida: {acao}")

if __name__ == "__main__":
    evento = os.environ.get("EVENTO", "")
    if evento == "repository_dispatch":
        dados = json.loads(os.environ.get("DADOS") or "{}")
        venda(dados.get("acao", ""), dados.get("codigo", ""))
    processar_pedidos()
