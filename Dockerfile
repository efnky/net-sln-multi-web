FROM mcr.microsoft.com/dotnet/sdk:8.0 AS builder
WORKDIR /src
COPY global.json ./
COPY net-sln-multi-web.sln ./
COPY WebA/WebA.csproj WebA/
COPY WebB/WebB.csproj WebB/
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:8.0
ENV DOTNET_RUNNING_IN_CONTAINER=true
ENV ASPNETCORE_URLS=http://+:5000
WORKDIR /app
COPY --from=builder /app/publish .
EXPOSE 5000
USER 1654
ENTRYPOINT ["dotnet", "WebA.dll"]