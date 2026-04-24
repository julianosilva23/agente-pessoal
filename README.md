# Agente pessoal - Semana 1

Setup local simples para usar Aider com modelos diferentes via LiteLLM Proxy, sempre trabalhando em branch Git separada.

## Objetivo

Ao final da semana 1, o fluxo deve estar funcionando assim:

```text
Aider
  -> LiteLLM Proxy
    -> OpenAI / Claude / Gemini / outro modelo
      -> este repositorio local, em branch separada
```

Este repo nao tenta criar um "super agente". Ele existe para deixar o basico operavel: instalar, configurar, testar, revisar diffs e manter segredos fora do Git.

## Estrutura

```text
.
├── docker-compose.yml
├── litellm_config.example.yaml
├── .env.example
├── docs/
│   ├── semana-1.md
│   └── seguranca-git.md
└── scripts/
    ├── bootstrap.sh
    ├── start-litellm.sh
    └── run-aider-via-litellm.sh
```

## Comeco rapido

1. Crie uma branch de trabalho:

```bash
git checkout -b ai/aider-test
```

2. Copie os arquivos de exemplo:

```bash
cp .env.example .env
cp litellm_config.example.yaml litellm_config.yaml
```

3. Edite `.env` com suas chaves reais.

4. Instale as ferramentas locais:

```bash
./scripts/bootstrap.sh
```

5. Suba o LiteLLM:

```bash
./scripts/start-litellm.sh
```

6. Em outro terminal, rode o Aider passando pelo LiteLLM:

```bash
./scripts/run-aider-via-litellm.sh
```

## Regra de seguranca da semana 1

- Nunca rode Aider em projeto importante fora de uma branch.
- Nunca commite `.env` real, chaves de API ou tokens.
- Sempre rode `git diff` antes de aceitar qualquer mudanca.
- Comece com tarefas pequenas: explicar estrutura, criar README, refatorar um script isolado.

Veja o roteiro completo em [docs/semana-1.md](docs/semana-1.md).
