#!/bin/bash
set -e

# Generate JWT secret on first run and persist it
JWT_FILE=/root/jwt_secret
if [ ! -f "$JWT_FILE" ]; then
    openssl rand -hex 32 > "$JWT_FILE"
fi

export AppSettings__Jwt__Key=$(cat "$JWT_FILE")
export AppSettings__ConnectionStrings__NudgeDb="Data Source=/root/nudge.db"
export ASPNETCORE_URLS="http://+:8080"
export ASPNETCORE_ENVIRONMENT=Production

exec dotnet /app/Nudge.API.dll
