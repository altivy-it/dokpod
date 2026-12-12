# Realm e tema Keycloak do Dokpod

Este diretório versiona somente o que pertence ao Dokpod na plataforma de
identidade: o realm `dokpod` (`realm/dokpod-realm.json`), o tema de login
`dokpod` (`themes/`) e o script que gera o artefato do tema.

Gateway nginx, PostgreSQL e Keycloak **não** pertencem ao Dokpod. Eles vêm
exclusivamente da plataforma `altivy-identity` do repositório
`architecture-knowledge-base` (`platforms/identity`), conforme o
[ADR 2026-0004](../../docs/adr/2026-0004-plataforma-global-de-identidade.md).
Não crie Compose, containers ou volumes próprios dessa infraestrutura. A stack
legada `altivy-keycloak-lab` (rede `altivy-edge`) foi removida em 2026-12-11; ela
continua disponível apenas no histórico Git.

## Pré-requisitos

- PowerShell 7;
- plataforma `altivy-identity` em execução, publicada em `https://localhost:7443`
  (consulte `architecture-knowledge-base/platforms/identity/README.md`);
- certificado do gateway confiável no host (com CA local, aponte `SSL_CERT_FILE`
  para um bundle que a inclua);
- arquivo externo de secrets do Dokpod, descrito abaixo.

## Secrets externos

Use o arquivo externo do Dokpod para valores específicos do produto:

```powershell
$SecretsDirectory = Join-Path $env:APPDATA 'Microsoft\UserSecrets\Dokpod'
New-Item -ItemType Directory -Force $SecretsDirectory | Out-Null
notepad (Join-Path $SecretsDirectory '.env')
```

Variáveis do Dokpod reconhecidas:

- `DOKPOD_KEYCLOAK_ADMIN_USERNAME`, opcional e normalmente vazio na stack compartilhada; quando preenchido, sobrescreve o usuário administrativo usado pelo script de reconciliação;
- `DOKPOD_KEYCLOAK_ADMIN_PASSWORD`, opcional e normalmente vazio na stack compartilhada; quando preenchido, sobrescreve a senha administrativa usada pelo script de reconciliação;
- `DOKPOD_BFF_CLIENT_SECRET`, opcional para fixar o secret do client confidencial;
- `DOKPOD_PROVISIONER_CLIENT_SECRET`, opcional para fixar o secret do client de provisionamento;
- `DOKPOD_ADMIN_EMAIL`, opcional para criar o usuário inicial `dokpod-admin`;
- `DOKPOD_ADMIN_TEMPORARY_PASSWORD`, opcional e com mínimo de 14 caracteres;
- `DOKPOD_SMTP_*` e `DOKPOD_IDP_*`, opcionais para SMTP e provedores sociais.

A credencial de bootstrap (`-Bootstrap`) vem do arquivo externo da plataforma,
`%APPDATA%\Microsoft\UserSecrets\Altivy.Identity\.env`, lido somente pelo
script de reconciliação. A reconciliação cotidiana usa
`DOKPOD_PROVISIONER_CLIENT_SECRET`, sem a credencial do realm `master`.

Não coloque `.env`, exports de realm com usuários, dumps ou backups dentro do
repositório.

## Gerar o tema

```powershell
./build-theme.ps1
```

Resultado esperado:

```text
Artefato do tema criado em .../deploy/keycloak/.build/keycloak-theme
Arquivos: 9
```

O tema segue o design system do console (Altivy, ADR 2026-0005): tema único
escuro, fonte Outfit, cartão de vidro, campos e CTA teal. Ele não mantém cópia
dos tokens: o script copia `tokens.css`, `fonts.css` e as fontes Outfit (OFL 1.1)
de `frontend/web/src/styles` para `resources/css/` do artefato. Por isso o tema
só funciona a partir do artefato gerado, nunca da pasta `themes/` direto.

A única cor fora dos tokens é a do símbolo D (`#b7f34a`, em
`resources/img/dokpod-mark.svg`), exceção de marca aprovada pelo solicitante. O
nome ao lado do símbolo é o `displayName` do realm, e a tagline vem do CSS. O
realm usa pt-BR como idioma único (`supportedLocales` e `defaultLocale`).

Para confirmar que o asset canônico do Dokpod existe:

```powershell
./build-theme.ps1 -BrandRoot ../../docs/assets/brand
```

## Publicar o tema na plataforma

Publique o artefato gerado com o script da plataforma, a partir de
`architecture-knowledge-base/platforms/identity`:

```powershell
./scripts/publish-product-theme.ps1 -Product dokpod -SourcePath <dokpod>/deploy/keycloak/.build/keycloak-theme/dokpod -DryRun
./scripts/publish-product-theme.ps1 -Product dokpod -SourcePath <dokpod>/deploy/keycloak/.build/keycloak-theme/dokpod
```

## Reconciliar o realm Dokpod

Execute a partir da raiz do repositório:

```powershell
./tools/scripts/configure-keycloak.ps1 -DryRun
./tools/scripts/configure-keycloak.ps1 -SkipUser
```

O script cria ou atualiza:

- realm `dokpod` com login theme `dokpod`;
- clients `dokpod-api`, `dokpod-provisioner`, `dokpod-bff`, `dokpod-lab` e `dokpod-authorization-spike`;
- callbacks loopback `http://localhost:8765/callback/` e `http://127.0.0.1:8765/callback/` no client público `dokpod-lab`, além do redirect local existente `http://localhost:8080/`;
- mapper de audience `dokpod-api` para os clients que chamam a API;
- roles `Administrator`, `Operator`, `Auditor` e `Reader`;
- grupos `/dokpod/administrators`, `/dokpod/operators`, `/dokpod/auditors` e `/dokpod/readers`;
- SMTP e provedores sociais quando as variáveis correspondentes existirem.

As permissões de cada ambiente são criadas por
`tools/scripts/provision-environment-authorization.ps1` como permissões **por scope**
(tipo `scope`, decisão afirmativa entre policies): cada pedido avalia só a permissão
daquele scope, o que permite conceder, por exemplo, só `environment:read` a um grupo de
leitores. Permissões antigas do tipo `resource` (anteriores à spec 023) são convertidas
pelo próprio script, preservando nomes e policies; nesse tipo o Keycloak avaliava todas
as permissões do recurso em qualquer pedido e quem não tinha todos os scopes era negado
em tudo.

Depois de alterar clients ou callbacks, execute a reconciliação novamente. Ela
preserva o redirect local do `dokpod-lab` e adiciona o callback usado por
`tools/scripts/get-keycloak-spike-token.ps1`.

Os scripts usam `https://localhost:7443` como `BaseUrl` padrão. Em outro
ambiente, informe `-BaseUrl` explicitamente.

## Links locais

- Login customizado do realm `dokpod`:
  <https://localhost:7443/realms/dokpod/protocol/openid-connect/auth?client_id=dokpod-lab&redirect_uri=http%3A%2F%2Flocalhost%3A8765%2Fcallback%2F&response_type=code&scope=openid>
- Discovery OIDC do realm:
  <https://localhost:7443/realms/dokpod/.well-known/openid-configuration>
- Console administrativo:
  <https://localhost:7443/admin/>

O console administrativo autentica no realm `master` e pode permanecer com o
tema padrão. Para validar a identidade visual do Dokpod, use o link de login do
realm `dokpod`.
