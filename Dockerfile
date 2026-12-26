# syntax=docker/dockerfile:1
# One image per solution: pick the project with --build-arg PROJECT=<path to .csproj>.
ARG SDK_IMAGE=mcr.microsoft.com/dotnet/sdk:11.0
FROM ${SDK_IMAGE} AS build
ARG PROJECT="Codeforces/A_Say Hello/A_Say Hello.csproj"
WORKDIR /src
COPY . .
RUN dotnet publish "$PROJECT" -c Release -o /app -p:AssemblyName=app

FROM mcr.microsoft.com/dotnet/runtime:11.0 AS final
WORKDIR /app
ENV DOTNET_CLI_TELEMETRY_OPTOUT=1
COPY --from=build /app ./
USER $APP_UID
ENTRYPOINT ["dotnet", "app.dll"]
