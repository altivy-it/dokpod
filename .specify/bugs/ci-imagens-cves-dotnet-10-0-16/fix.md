# Correção de Bug: CVEs HIGH na base .NET 10.0.15 reprovam o gate de imagens

- **Slug**: ci-imagens-cves-dotnet-10-0-16
- **Corrigido em**: 2026-12-11
- **Avaliação**: ./assessment.md
- **Estado**: applied

## Resumo

As imagens de runtime passam a derivar de `lzocateli/dotnet-aspnet:10.0.16-noble-v1`.

## Alterações

| Arquivo | Alteração | Notas |
|------|--------|-------|
| `backend/apps/Dokpod.ControlPlane.Api/Dockerfile` | modificado | Base 10.0.16. |
| `backend/apps/Dokpod.ControlPlane.Api/Business.Dockerfile` | modificado | Idem. |
| `backend/apps/Dokpod.Bff/Dockerfile` | modificado | `DOTNET_RUNTIME_IMAGE` padrão 10.0.16. |
| `deploy/agent/Dockerfile` | modificado | Idem. |
| `deploy/installer/Dockerfile` | modificado | Base 10.0.16. |
| `docs/backend.md`, `docs/distribuicao.md` | documentação | Versão da base. |

## Testes Adicionados ou Atualizados

- Nenhum; o gate de `validate-release-images.ps1` cobre a regressão.

## Verificação Local

- `podman build --format docker` das imagens `api`, `bff`, `web` e `agent` e Trivy 0.72.0 (`HIGH,CRITICAL`, sem `--ignore-unfixed`; `--pkg-types os` na web), avaliados pela política do script (correção disponível reprova; sem correção exige aceite vigente em `tools/security/trivy-acceptances.json`): as quatro aprovadas.
- O script original não roda neste host porque monta `/var/run/docker.sock`; a avaliação reproduziu a mesma política.

## Desvios da Avaliação

Nenhum.

## Acompanhamento

- Confirmar os jobs `Images` e `Installer` no CI real.
