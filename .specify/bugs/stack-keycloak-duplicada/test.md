# Verificação de Bug: stack Keycloak/nginx/PostgreSQL legada duplica a plataforma de identidade

- **Slug**: stack-keycloak-duplicada
- **Verificado em**: 2026-12-11
- **Avaliação**: ./assessment.md
- **Correção**: ./fix.md
- **Resultado**: resolved

## Evidências

| Verificação | Resultado |
|---|---|
| Nenhum Compose do Dokpod declara gateway, PostgreSQL ou Keycloak próprios | aprovado |
| Referências à stack legada e a caminhos `AltivyNotes/` na documentação vigente | nenhuma |
| `--help` e `-DryRun` dos scripts de Keycloak | aprovados; padrão `https://localhost:7443` |

## Conclusão

Resolvido. A identidade do Dokpod depende somente da plataforma `altivy-identity`.
