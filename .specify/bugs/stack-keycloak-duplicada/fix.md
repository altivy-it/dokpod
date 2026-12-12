# Correção de Bug: stack Keycloak/nginx/PostgreSQL legada duplica a plataforma de identidade

- **Slug**: stack-keycloak-duplicada
- **Corrigido em**: 2026-12-11
- **Avaliação**: ./assessment.md
- **Estado**: applied

## Resumo

O Compose legado foi removido e o Dokpod passa a documentar e usar somente a
plataforma `altivy-identity` do `architecture-knowledge-base`. O antigo
AltivyNotes é tratado como Nodra na documentação.

## Alterações

| Arquivo | Alteração | Notas |
|------|--------|-------|
| `deploy/keycloak/docker-compose-keycloak.yaml` | removido | Gateway, PostgreSQL e Keycloak próprios; conteúdo preservado no histórico Git. |
| `deploy/keycloak/README.md` | modificado | Realm, tema, publicação via `publish-product-theme.ps1` e reconciliação na plataforma `altivy-identity`. |
| `tools/scripts/configure-keycloak.ps1` | modificado | `BaseUrl` padrão `https://localhost:7443`. |
| `tools/scripts/provision-environment-authorization.ps1` | modificado | Idem. |
| `tools/scripts/test-keycloak-authorization-spike.ps1` | modificado | Idem. |
| `docs/adr/2026-0004-plataforma-global-de-identidade.md` | documentação | Encerra a janela de rollback. |
| `docs/*.md`, `deploy/e2e/README.md`, `.github/plano-migracao-prompts-skills.md` | documentação | AltivyNotes → Nodra. |

## Testes Adicionados ou Atualizados

- Nenhum teste novo; os scripts mantêm o contrato de ajuda e de `-DryRun`.

## Verificação Local

- `--help` dos três scripts alterados: código 0.
- `configure-keycloak.ps1 -DryRun` sem `-BaseUrl`: plano para `https://localhost:7443/admin/realms/dokpod`.
- Busca por `docker-compose-keycloak`, `altivy-keycloak-lab` e `altivy-edge` fora de specs e do histórico: nenhuma referência.
- O instalador e o E2E já passavam `-BaseUrl` explicitamente; não dependem do padrão.

## Desvios da Avaliação

Nenhum.

## Acompanhamento

- O client `dokpod-lab` mantém o redirect legado `http://localhost:8080/` no realm; removê-lo exige reconciliação do realm e fica para uma tarefa própria.
