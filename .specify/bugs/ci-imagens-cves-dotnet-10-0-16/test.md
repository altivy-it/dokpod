# Verificação de Bug: CVEs HIGH na base .NET 10.0.15 reprovam o gate de imagens

- **Slug**: ci-imagens-cves-dotnet-10-0-16
- **Verificado em**: 2026-12-11
- **Avaliação**: ./assessment.md
- **Correção**: ./fix.md
- **Resultado**: resolved locally; CI pendente

## Evidências

| Verificação | Resultado |
|---|---|
| Trivy local das quatro imagens com a política do dokpod | aprovado |
| Job `Images` no CI do PR #195 | pendente da nova execução |
