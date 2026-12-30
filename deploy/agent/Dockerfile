# syntax=docker/dockerfile:1

ARG DOTNET_SDK_IMAGE=lzocateli/dotnet-sdk:10.0.403-noble-v1
ARG DOTNET_RUNTIME_IMAGE=lzocateli/dotnet-aspnet:10.0.16-noble-v1

FROM ${DOTNET_SDK_IMAGE} AS build

WORKDIR /src

COPY --chown=${APP_UID}:${APP_UID} contracts/agent/ contracts/agent/
COPY --chown=${APP_UID}:${APP_UID} backend/Directory.Build.props backend/Directory.Packages.props backend/
COPY --chown=${APP_UID}:${APP_UID} backend/apps/Dokpod.Agent/Dokpod.Agent.csproj backend/apps/Dokpod.Agent/
COPY --chown=${APP_UID}:${APP_UID} backend/libs/Dokpod.Agent.Application/Dokpod.Agent.Application.csproj backend/libs/Dokpod.Agent.Application/
COPY --chown=${APP_UID}:${APP_UID} backend/libs/Dokpod.Agent.Contracts/Dokpod.Agent.Contracts.csproj backend/libs/Dokpod.Agent.Contracts/
COPY --chown=${APP_UID}:${APP_UID} backend/libs/Dokpod.Agent.Infrastructure/Dokpod.Agent.Infrastructure.csproj backend/libs/Dokpod.Agent.Infrastructure/
COPY --chown=${APP_UID}:${APP_UID} backend/libs/Dokpod.Domain/Dokpod.Domain.csproj backend/libs/Dokpod.Domain/

RUN dotnet restore backend/apps/Dokpod.Agent/Dokpod.Agent.csproj

COPY --chown=${APP_UID}:${APP_UID} backend/apps/Dokpod.Agent/ backend/apps/Dokpod.Agent/
COPY --chown=${APP_UID}:${APP_UID} backend/libs/Dokpod.Agent.Application/ backend/libs/Dokpod.Agent.Application/
COPY --chown=${APP_UID}:${APP_UID} backend/libs/Dokpod.Agent.Contracts/ backend/libs/Dokpod.Agent.Contracts/
COPY --chown=${APP_UID}:${APP_UID} backend/libs/Dokpod.Agent.Infrastructure/ backend/libs/Dokpod.Agent.Infrastructure/
COPY --chown=${APP_UID}:${APP_UID} backend/libs/Dokpod.Domain/ backend/libs/Dokpod.Domain/

FROM build AS dev

ENV DOTNET_ENVIRONMENT=Development

ENTRYPOINT ["dotnet", "run", "--no-restore", "--project", "backend/apps/Dokpod.Agent/Dokpod.Agent.csproj"]

FROM build AS publish

# D11 (.specify/bugs/versao-candidata-binarios): a versão da tag, passada pelo publish, prevalece sobre o VersionPrefix do commit.
ARG RELEASE_VERSION=
RUN case "$RELEASE_VERSION" in *[!0-9A-Za-z.-]*) echo "RELEASE_VERSION inválida" >&2; exit 1 ;; esac \
    && dotnet publish backend/apps/Dokpod.Agent/Dokpod.Agent.csproj \
    --configuration Release \
    --no-restore \
    --output /src/out \
    /p:UseAppHost=false ${RELEASE_VERSION:+/p:Version=$RELEASE_VERSION}

FROM ${DOTNET_RUNTIME_IMAGE} AS runtime

ARG IMAGE_VERSION=0.1.0-dev

LABEL org.opencontainers.image.title="Dokpod Agent" \
    org.opencontainers.image.description="Agente Dokpod para inventário e operações permitidas em containers locais." \
    org.opencontainers.image.source="https://github.com/altivy-it/dokpod" \
    org.opencontainers.image.documentation="https://github.com/altivy-it/dokpod/blob/main/docs/distribuicao.md" \
    org.opencontainers.image.url="https://github.com/altivy-it/dokpod" \
    org.opencontainers.image.version="${IMAGE_VERSION}"

USER root
# CVE-2026-150246 (HIGH, corrigida em 1:4.13+dfsg1-4ubuntu3.4): a base 10.0.16-noble-v1 traz login/passwd vulneráveis.
# CVE-2026-109518 (HIGH, sem correção): o apt só serve ao build; não fica na imagem final, que não instala pacotes em execução.
RUN install --directory --owner="${APP_UID}" --group="${APP_UID}" --mode=0700 /var/lib/dokpod-agent \
    && apt-get update \
    && apt-get install --yes --no-install-recommends --only-upgrade login passwd \
    && rm -rf /var/lib/apt/lists/* \
    && apt-get purge --yes --allow-remove-essential apt libapt-pkg6.0t64

COPY --from=publish --chown=${APP_UID}:${APP_UID} /src/out/ /app/

# Spec 005 FR-008: licença do Dokpod dentro da imagem e no rótulo OCI.
LABEL org.opencontainers.image.licenses="AGPL-3.0-only"
COPY LICENSE /usr/share/licenses/dokpod/LICENSE
USER ${APP_UID}:${APP_UID}

VOLUME ["/var/lib/dokpod-agent"]

HEALTHCHECK --interval=30s --timeout=3s --start-period=15s --retries=3 \
    CMD test -f /var/lib/dokpod-agent/health/ready.json || exit 1

ENTRYPOINT ["dotnet", "Dokpod.Agent.dll"]