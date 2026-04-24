# Semana 1 - Aider + LiteLLM local

## Meta

Criar um setup simples onde voce consegue usar modelos diferentes como commodity para mexer em codigo, revisar, refatorar e criar scripts.

Foco da semana:

- Aider instalado e testado.
- LiteLLM Proxy rodando localmente.
- Pelo menos um provedor configurado.
- Trabalho sempre em branch separada.
- Revisao obrigatoria com `git diff`.

## Dia 1 - Instalar Aider e testar direto

Instale o Aider:

```bash
python -m pip install aider-install
aider-install
```

Entre em um projeto Git:

```bash
cd caminho/do/seu/projeto
git checkout -b ai/aider-test
```

Teste direto com um modelo:

```bash
aider --model openai/gpt-4.1
```

Ou comece simples:

```bash
aider
```

Primeiro pedido recomendado:

```text
Leia o projeto e me explique rapidamente a estrutura. Nao altere arquivos ainda.
```

Depois, uma alteracao pequena:

```text
Crie um README curto explicando como rodar esse projeto localmente.
```

Revise:

```bash
git diff
```

## Dia 2 - Subir LiteLLM Proxy

Copie os exemplos:

```bash
cp .env.example .env
cp litellm_config.example.yaml litellm_config.yaml
```

Edite `.env` e preencha pelo menos uma chave real.

Suba o proxy:

```bash
./scripts/start-litellm.sh
```

Teste o endpoint:

```bash
curl http://localhost:4000/v1/models \
  -H "Authorization: Bearer $LITELLM_MASTER_KEY"
```

## Dia 3 - Aider via LiteLLM

Com o LiteLLM rodando:

```bash
./scripts/run-aider-via-litellm.sh
```

Pedido inicial recomendado:

```text
Leia este repositorio e sugira 3 melhorias pequenas. Nao altere arquivos ainda.
```

## Dia 4 - Custos, budgets e modelos

Use o LiteLLM como ponto unico para trocar modelos. Comece com poucos aliases no `litellm_config.yaml` e documente quais modelos funcionaram melhor para:

- explicacao de codigo;
- refatoracao;
- criacao de scripts;
- revisao de diffs.

## Dia 5 - Fluxo Git minimo

Antes de qualquer sessao:

```bash
git status
git checkout -b ai/nome-da-tarefa
```

Depois da sessao:

```bash
git diff
git status
```

Se a mudanca ficou boa:

```bash
git add .
git commit -m "Describe the AI-assisted change"
```

## Checklist de conclusao

- [ ] `aider` abre localmente.
- [ ] LiteLLM responde em `http://localhost:4000`.
- [ ] Aider consegue usar o endpoint do LiteLLM.
- [ ] `.env` real nao aparece no Git.
- [ ] Voce testou uma mudanca pequena em branch separada.
- [ ] Voce revisou a mudanca com `git diff`.
