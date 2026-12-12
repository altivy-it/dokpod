# Verificação de Bug: CVEs HIGH na base .NET 10.0.15 reprovam o gate de imagens

- **Slug**: ci-imagens-cves-dotnet-10-0-16
- **Verificado em**: 2026-12-11
- **Avaliação**: ./assessment.md
- **Correção**: ./fix.md
- **Resultado**: resolved

## Evidências

| Verificação | Resultado |
|---|---|
| Trivy local das quatro imagens com a política do dokpod | aprovado |
| CI completo do PR #195 em `2dd206e` (inclui `Images` e `Installer`) | aprovado |
