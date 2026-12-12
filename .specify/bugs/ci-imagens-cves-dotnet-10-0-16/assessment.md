# Avaliação de Bug: CVEs HIGH na base .NET 10.0.15 reprovam o gate de imagens

- **Slug**: ci-imagens-cves-dotnet-10-0-16
- **Criada em**: 2026-12-11
- **Origem**: texto colado (job `Images` do PR #195, run `48915862411`)
- **Veredito**: valid
- **Severidade**: high

## Relato (literal ou resumido)

`tools/scripts/validate-release-images.ps1` reprova `dokpod-api:ci` com 10
achados `HIGH` com correção disponível: `libc6`/`libc-bin` `2.39-0ubuntu8.9`
(CVE-2026-136270, corrigido em `2.39-0ubuntu8.13`) e os runtimes
`Microsoft.NETCore.App`/`Microsoft.AspNetCore.App` `10.0.15` (CVE-2026-128145,
-133284, -133285, -133289, -133290, -133298, -136568, -136570; corrigidos em
`10.0.16`).

## Sintoma

Todo PR falha no gate de imagens porque a base de runtime acumulou CVEs
publicadas depois do último CI verde da `main` (2026-11-28).

## Reprodução

1. Executar o CI (job `Images`) com a base `lzocateli/dotnet-aspnet:10.0.15-noble-v1`.
2. O scan Trivy da API reprova com os achados acima.

## Caminhos de Código Suspeitos

- `backend/apps/Dokpod.ControlPlane.Api/Dockerfile`, `Business.Dockerfile`, `backend/apps/Dokpod.Bff/Dockerfile`, `deploy/agent/Dockerfile` e `deploy/installer/Dockerfile` — base de runtime `10.0.15-noble-v1`.
- `docs/backend.md` e `docs/distribuicao.md` — documentam a base.

## Hipótese de Causa Raiz

Novas CVEs da glibc do Ubuntu 24.04 e do runtime .NET 10.0.15; sem regressão de código. Confiança: high.

## Correção Proposta

**Preferencial**: trocar a base de runtime para `lzocateli/dotnet-aspnet:10.0.16-noble-v1`
(runtimes 10.0.16 e `libc6 2.39-0ubuntu8.13`, mesma receita MIT) em todos os
Dockerfiles e na documentação.

**Arquivos Prováveis de Alteração**: os Dockerfiles acima, `docs/backend.md` e `docs/distribuicao.md`.

**Testes a Adicionar ou Atualizar**: nenhum; o gate existente cobre a regressão.

## Riscos e Considerações

- Atualização de patch do runtime: baixo risco.

## Perguntas em Aberto

- Nenhuma.
