FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
EXPOSE 8080

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
ARG BUILD_CONFIGURATION=Release
WORKDIR /src
COPY ["nudge/Nudge.API/Nudge.API.csproj", "nudge/Nudge.API/"]
COPY ["nudge/Nudge.Client/Nudge.Client.csproj", "nudge/Nudge.Client/"]
COPY ["nudge/Nudge.Shared/Nudge.Shared.csproj", "nudge/Nudge.Shared/"]
RUN dotnet restore "nudge/Nudge.API/Nudge.API.csproj"
COPY . .
WORKDIR "/src/nudge/Nudge.API"
RUN dotnet build "Nudge.API.csproj" -c $BUILD_CONFIGURATION -o /app/build

FROM build AS publish
ARG BUILD_CONFIGURATION=Release
RUN dotnet publish "Nudge.API.csproj" -c $BUILD_CONFIGURATION -o /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
COPY docker_entrypoint.sh /usr/local/bin/docker_entrypoint.sh
RUN chmod +x /usr/local/bin/docker_entrypoint.sh
ENTRYPOINT ["docker_entrypoint.sh"]
