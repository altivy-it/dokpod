# syntax=docker/dockerfile:1
# Spec 031 T061 (U4): variante Business do Dockerfile ao lado. O workflow gerenciado de imagens não aceita
# build-arg; este arquivo só muda o padrão de DOKPOD_EDITION e os rótulos (BusinessDockerfileTests impede outra divergência).
FROM lzocateli/dotnet-sdk:10.0.403-noble-v1 AS build
USER root
WORKDIR /src

COPY global.json ./
COPY backend/Directory.Build.props backend/Directory.Packages.props ./backend/
COPY contracts/agent/ contracts/agent/
# Spec 027 D-005: mensagens OTLP de logs compiladas no build.
COPY contracts/vendor/opentelemetry-proto/ contracts/vendor/opentelemetry-proto/
COPY backend/libs/Dokpod.Agent.Contracts/Dokpod.Agent.Contracts.csproj backend/libs/Dokpod.Agent.Contracts/
COPY backend/libs/Dokpod.ControlPlane.Application/Dokpod.ControlPlane.Application.csproj backend/libs/Dokpod.ControlPlane.Application/
COPY backend/libs/Dokpod.ControlPlane.Infrastructure/Dokpod.ControlPlane.Infrastructure.csproj backend/libs/Dokpod.ControlPlane.Infrastructure/
COPY backend/libs/Dokpod.Domain/Dokpod.Domain.csproj backend/libs/Dokpod.Domain/
COPY backend/libs/Dokpod.Licensing/Dokpod.Licensing.csproj backend/libs/Dokpod.Licensing/
COPY backend/apps/Dokpod.ControlPlane.Api/Dokpod.ControlPlane.Api.csproj backend/apps/Dokpod.ControlPlane.Api/
RUN dotnet restore backend/apps/Dokpod.ControlPlane.Api/Dokpod.ControlPlane.Api.csproj

COPY backend/ backend/

FROM build AS dev

ENV ASPNETCORE_ENVIRONMENT=Development

ENTRYPOINT ["dotnet", "watch", "run", "--no-restore", "--project", "backend/apps/Dokpod.ControlPlane.Api/Dokpod.ControlPlane.Api.csproj"]

FROM build AS publish

# Spec 031 T061 (D-009): edição fixada no build. Vazio = CE; `--build-arg DOKPOD_EDITION=Business` compõe o licenciamento.
ARG DOKPOD_EDITION=Business
# D11 (.specify/bugs/versao-candidata-binarios): a versão da tag, passada pelo publish, prevalece sobre o VersionPrefix do commit.
ARG RELEASE_VERSION=
RUN case "$RELEASE_VERSION" in *[!0-9A-Za-z.-]*) echo "RELEASE_VERSION inválida" >&2; exit 1 ;; esac \
    && dotnet publish backend/apps/Dokpod.ControlPlane.Api/Dokpod.ControlPlane.Api.csproj --configuration Release --no-restore --output /app/publish /p:UseAppHost=false ${DOKPOD_EDITION:+/p:DokpodEdition=$DOKPOD_EDITION} ${RELEASE_VERSION:+/p:Version=$RELEASE_VERSION}

FROM lzocateli/dotnet-aspnet:10.0.16-noble-v1 AS runtime
LABEL org.opencontainers.image.title="dokpod-api-business" \
    org.opencontainers.image.description="API do plano de controle Dokpod, edição Business (licenciamento offline, spec 031)." \
    org.opencontainers.image.source="https://github.com/altivy-it/dokpod" \
    org.opencontainers.image.documentation="https://github.com/altivy-it/dokpod/tree/main/deploy/e2e" \
    org.opencontainers.image.url="https://github.com/altivy-it/dokpod"
WORKDIR /app
USER root
# CVE-2026-150246 (HIGH, corrigida em 1:4.13+dfsg1-4ubuntu3.4): a base 10.0.16-noble-v1 traz login/passwd vulneráveis.
# CVE-2026-109518 (HIGH, sem correção): o apt só serve ao build; não fica na imagem final, que não instala pacotes em execução.
RUN apt-get update \
    && apt-get install --yes --no-install-recommends curl \
    && apt-get install --yes --no-install-recommends --only-upgrade login passwd \
    && apt-get purge --yes --allow-remove-essential apt libapt-pkg6.0t64 \
    && rm -rf /var/lib/apt/lists/*
COPY --from=publish /app/publish ./
# Spec 033 (FR-040, D-013): catálogo SQL legível e alterável fora da imagem; o runtime só o lê embutido na assembly.
COPY --from=publish /src/backend/libs/Dokpod.ControlPlane.Infrastructure/Sql/ /app/sql/
COPY --from=publish /src/backend/libs/Dokpod.ControlPlane.Infrastructure/Migrations/Script/ /app/sql/Migrations/Script/
# Spec 005 FR-008: licença do Dokpod dentro da imagem e no rótulo OCI.
LABEL org.opencontainers.image.licenses="AGPL-3.0-only"
COPY LICENSE /usr/share/licenses/dokpod/LICENSE
COPY contracts/vendor/opentelemetry-proto/LICENSE /usr/share/licenses/dokpod/opentelemetry-proto/LICENSE
USER $APP_UID
EXPOSE 7443 8080
HEALTHCHECK --interval=10s --timeout=3s --start-period=10s --retries=6 CMD curl --fail --silent http://127.0.0.1:8080/health/live || exit 1
ENTRYPOINT ["dotnet", "Dokpod.ControlPlane.Api.dll"]