# HiTechCloud ID (OAuth 2.0 / OpenID Connect) — .NET SDK

NuGet package: `HiTechCloud.Id` (.NET 8).

```csharp
using HiTechCloud.Id;

var client = new IdClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_ID_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.Id.Tests`. See the repository [README](../README.md) for the full guide.
