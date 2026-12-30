# syntax=docker/dockerfile:1
ARG DOTNET_SDK_IMAGE=lzocateli/dotnet-sdk:10.0.403-noble-v1
ARG DOTNET_RUNTIME_IMAGE=lzocateli/dotnet-aspnet:10.0.16-noble-v1
FROM ${DOTNET_SDK_IMAGE} AS build
WORKDIR /src
COPY --chown=${APP_UID}:${APP_UID} backend/Directory.Build.props backend/Directory.Packages.props backend/
COPY --chown=${APP_UID}:${APP_UID} backend/apps/Dokpod.Bff/Dokpod.Bff.csproj backend/apps/Dokpod.Bff/
RUN dotnet restore backend/apps/Dokpod.Bff/Dokpod.Bff.csproj
COPY --chown=${APP_UID}:${APP_UID} backend/apps/Dokpod.Bff/ backend/apps/Dokpod.Bff/

FROM build AS dev

ENV DOTNET_ENVIRONMENT=Development

ENTRYPOINT ["dotnet", "watch", "run", "--no-restore", "--project", "backend/apps/Dokpod.Bff/Dokpod.Bff.csproj"]

FROM build AS publish

# D11 (.specify/bugs/versao-candidata-binarios): a versão da tag, passada pelo publish, prevalece sobre o VersionPrefix do commit.
ARG RELEASE_VERSION=
RUN case "$RELEASE_VERSION" in *[!0-9A-Za-z.-]*) echo "RELEASE_VERSION inválida" >&2; exit 1 ;; esac \
    && dotnet publish backend/apps/Dokpod.Bff/Dokpod.Bff.csproj --configuration Release --no-restore --output /src/out /p:UseAppHost=false ${RELEASE_VERSION:+/p:Version=$RELEASE_VERSION}

FROM ${DOTNET_RUNTIME_IMAGE} AS runtime
ARG IMAGE_VERSION=0.1.0-dev
LABEL org.opencontainers.image.title="Dokpod BFF" org.opencontainers.image.description="BFF Dokpod para sessão OIDC server-side e proteção antiforgery." org.opencontainers.image.source="https://github.com/altivy-it/dokpod" org.opencontainers.image.documentation="https://github.com/altivy-it/dokpod/blob/main/docs/arquitetura.md" org.opencontainers.image.url="https://github.com/altivy-it/dokpod" org.opencontainers.image.version="${IMAGE_VERSION}"
# CVE-2026-150246 (HIGH, corrigida em 1:4.13+dfsg1-4ubuntu3.4): a base 10.0.16-noble-v1 traz login/passwd vulneráveis.
# CVE-2026-109518 (HIGH, sem correção): o apt só serve ao build; não fica na imagem final, que não instala pacotes em execução.
USER root
RUN apt-get update \
	&& apt-get install --yes --no-install-recommends curl \
	&& apt-get install --yes --no-install-recommends --only-upgrade login passwd \
	&& apt-get purge --yes --allow-remove-essential apt libapt-pkg6.0t64 \
	&& rm -rf /var/lib/apt/lists/* \
	&& install --directory --owner="${APP_UID}" --group="${APP_UID}" --mode=0700 /var/lib/dokpod-bff/keys
COPY --from=publish --chown=${APP_UID}:${APP_UID} /src/out/ /app/
# Spec 005 FR-008: licença do Dokpod dentro da imagem e no rótulo OCI.
LABEL org.opencontainers.image.licenses="AGPL-3.0-only"
COPY LICENSE /usr/share/licenses/dokpod/LICENSE
USER ${APP_UID}:${APP_UID}
VOLUME ["/var/lib/dokpod-bff"]
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 CMD curl --fail --silent http://localhost:8080/health/live || exit 1
ENTRYPOINT ["dotnet", "Dokpod.Bff.dll"]