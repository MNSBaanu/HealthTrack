FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY HealthTrack.csproj .
RUN dotnet restore HealthTrack.csproj
COPY . .
RUN dotnet publish HealthTrack.csproj -c Release -o /app --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app .
ENV ASPNETCORE_ENVIRONMENT=Production
ENV TZ=Asia/Colombo
EXPOSE 10000
USER app
ENTRYPOINT ["sh", "-c", "ASPNETCORE_HTTP_PORTS=${PORT:-10000} exec dotnet HealthTrack.dll"]
