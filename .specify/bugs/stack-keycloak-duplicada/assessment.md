# Avaliação de Bug: stack Keycloak/nginx/PostgreSQL legada duplica a plataforma de identidade

- **Slug**: stack-keycloak-duplicada
- **Criada em**: 2026-12-11
- **Origem**: texto colado (decisão do mantenedor: "não duplique a infra, mas considere o antigo projeto altivynotes como nodra agora")
- **Veredito**: valid
- **Severidade**: medium

## Relato (literal ou resumido)

A infraestrutura compartilhada (gateway nginx, PostgreSQL e Keycloak) deve vir
exclusivamente do `architecture-knowledge-base` (`platforms/identity`, projeto
`altivy-identity`). O Dokpod ainda versiona uma stack própria e cita o antigo
AltivyNotes, hoje Nodra.

## Sintoma

`deploy/keycloak/docker-compose-keycloak.yaml` sobe `altivy-nginx-proxy`,
`altivy-postresql` e `altivy-keycloak`, montando configuração de
`../../../AltivyNotes/deploy/...`, caminho que não existe mais. O README orienta
a usar essa stack, a rede `altivy-edge` e o arquivo de secrets do AltivyNotes.
Os scripts de Keycloak usam `http://localhost:8080`, endereço dessa stack, como
`BaseUrl` padrão. O esperado é usar somente a plataforma `altivy-identity`,
publicada em `https://localhost:7443`.

## Reprodução

1. Ler `deploy/keycloak/docker-compose-keycloak.yaml` e `deploy/keycloak/README.md`.
2. Observar serviços de gateway, PostgreSQL e Keycloak próprios e caminhos `AltivyNotes/`.
3. Executar `tools/scripts/configure-keycloak.ps1 -DryRun` sem `-BaseUrl`: o plano aponta para `http://localhost:8080`.

## Caminhos de Código Suspeitos

- `deploy/keycloak/docker-compose-keycloak.yaml` — infraestrutura duplicada.
- `deploy/keycloak/README.md` — procedimento da stack legada e referências ao AltivyNotes.
- `tools/scripts/configure-keycloak.ps1:113`, `tools/scripts/provision-environment-authorization.ps1:84`, `tools/scripts/test-keycloak-authorization-spike.ps1:63` — `BaseUrl` padrão da stack legada.
- `docs/adr/2026-0004-plataforma-global-de-identidade.md` — mantinha o Compose local "durante a janela de rollback".
- `docs/*.md` — menções ao AltivyNotes.

## Hipótese de Causa Raiz

A migração para a plataforma global (ADR 2026-0004) manteve o Compose local
como rollback e nunca o retirou. Os scripts herdaram o endereço dessa stack.
Confiança: high.

## Correção Proposta

**Preferencial**: remover o Compose legado; reescrever o README para gerar e
publicar o tema e reconciliar o realm na plataforma `altivy-identity`; trocar
o `BaseUrl` padrão dos três scripts para `https://localhost:7443`; registrar no
ADR 2026-0004 o fim da janela de rollback; renomear AltivyNotes para Nodra na
documentação vigente. Realm, tema e scripts do Dokpod permanecem.

**Arquivos Prováveis de Alteração**:
- `deploy/keycloak/docker-compose-keycloak.yaml` (removido)
- `deploy/keycloak/README.md`
- `tools/scripts/configure-keycloak.ps1`, `tools/scripts/provision-environment-authorization.ps1`, `tools/scripts/test-keycloak-authorization-spike.ps1`
- `docs/adr/2026-0004-plataforma-global-de-identidade.md` e documentos com AltivyNotes

**Testes a Adicionar ou Atualizar**:
- `--help` e `-DryRun` dos scripts alterados; validação de Markdown/links do repositório.

## Riscos e Considerações

- Quem ainda usa a stack legada perde o Compose; o conteúdo continua no histórico Git e a plataforma global é o caminho suportado.
- Mudança do `BaseUrl` padrão exige o certificado do gateway confiável no host.

## Perguntas em Aberto

- Nenhuma.
