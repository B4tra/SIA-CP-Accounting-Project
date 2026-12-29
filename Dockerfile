FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

COPY global.json SIA.sln ./
COPY src/SIA.Domain/SIA.Domain.csproj src/SIA.Domain/
COPY src/SIA.Application/SIA.Application.csproj src/SIA.Application/
COPY src/SIA.Infrastructure/SIA.Infrastructure.csproj src/SIA.Infrastructure/
COPY src/SIA.Web/SIA.Web.csproj src/SIA.Web/

RUN dotnet restore src/SIA.Web/SIA.Web.csproj

COPY src/ src/
RUN dotnet publish src/SIA.Web/SIA.Web.csproj -c Release -o /app/publish --no-restore /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl tzdata \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /var/lib/sia/dataprotection-keys \
    && chown -R $APP_UID:$APP_UID /var/lib/sia/dataprotection-keys

ENV ASPNETCORE_HTTP_PORTS=8080 \
    ASPNETCORE_ENVIRONMENT=Production \
    TZ=Asia/Jakarta

COPY --from=build /app/publish .

USER $APP_UID

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
    CMD curl -fsS http://localhost:8080/health || exit 1

ENTRYPOINT ["dotnet", "SIA.Web.dll"]
