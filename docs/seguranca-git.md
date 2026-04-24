# Seguranca basica com Git

## Branch obrigatoria

Antes de rodar Aider em qualquer projeto:

```bash
git status
git checkout -b ai/nome-da-tarefa
```

Se ja existir uma branch de teste:

```bash
git switch ai/aider-test
```

## Segredos fora do Git

Arquivos locais com segredo ficam ignorados:

- `.env`
- `litellm_config.yaml`

Use apenas os exemplos versionados:

- `.env.example`
- `litellm_config.example.yaml`

Antes de commitar, confira:

```bash
git status
git diff --cached
```

## Revisao minima depois de usar Aider

Rode:

```bash
git diff
```

Procure especialmente por:

- arquivos inesperados;
- chaves, tokens ou emails pessoais;
- mudancas grandes demais para a tarefa;
- remocao acidental de configuracoes;
- alteracoes em lockfiles ou dependencias que voce nao pediu.

## Desfazer com cuidado

Para descartar um arquivo especifico:

```bash
git restore caminho/do/arquivo
```

Para descartar apenas parte de uma mudanca:

```bash
git restore -p caminho/do/arquivo
```

Evite comandos destrutivos globais quando estiver experimentando.
