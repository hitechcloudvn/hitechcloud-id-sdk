> **English** | [Tiếng Việt](README.vi.md)

# HiTechCloud ID (OAuth 2.0 / OpenID Connect) SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-id-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-id-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

HiTechCloud ID is the OAuth 2.0 / OpenID Connect provider of the HiTechCloud ecosystem: Authorization Code + PKCE (S256 mandatory), refresh tokens, client credentials (service accounts), device flow, dynamic client registration, userinfo, introspection and revocation.

Official SDKs for **HiTechCloud ID (OAuth 2.0 / OpenID Connect)** in 8 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. 11 endpoints in 5 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://iam.hitechcloud.vn/api/v1/sso/oauth2` |
| Authentication | None (public endpoints) |
| Portal (keys, settings) | <https://iam.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/hitechcloud-id/tong-quan> |
| Laravel package | [hitechcloudvn/hitechcloud-id-laravel](https://github.com/hitechcloudvn/hitechcloud-id-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_ID_URL` | Base URL (default `https://iam.hitechcloud.vn/api/v1/sso/oauth2`) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Endpoint token/introspect/revoke/device_authorization xác thực client bằng client_id (+ client_secret cho client bí mật) trong THÂN form (client_secret_post) hoặc none + PKCE cho client công khai; KHÔNG nhận HTTP Basic. /userinfo dùng Authorization: Bearer <access_token>. Có tls_client_auth/self_signed_tls_client_auth qua mtls_endpoint_aliases (host mtls-iam.hitechcloud.vn) — SDK không cần hỗ trợ mặc định.

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-id-sdk/releases); registry publishing (npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io) is prepared and switched on once the registry tokens are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-id-sdk/releases/download/v0.1.0/hitechcloud-id-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-id @ git+https://github.com/hitechcloudvn/hitechcloud-id-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-id-sdk/go@v0.1.0` |
| PHP 8.1+ | add `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-id-sdk"}` to `repositories`, then `composer require hitechcloud/id-sdk:^0.1` |
| Java 17+ | download `hitechcloud-id-0.1.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-id:0.1.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Id.0.1.0.nupkg` from the release (`dotnet add package HiTechCloud.Id` once published) |
| Ruby 3.1+ | `gem "hitechcloud-id", git: "https://github.com/hitechcloudvn/hitechcloud-id-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-id = { git = "https://github.com/hitechcloudvn/hitechcloud-id-sdk", tag = "v0.1.0" }` |

## Quick start

**TypeScript**

```ts
import { Id } from "hitechcloud-id";

const client = new Id({  });
const result = await client.discovery.getOpenidConfiguration();
```

**Python**

```python
from hitechcloud_id import Id

client = Id()  # reads HITECHCLOUD_ID_* from the environment
result = client.discovery.get_openid_configuration()
```

**Go**

```go
client, err := id.NewClient(id.Options{}) // reads HITECHCLOUD_ID_*
result, err := client.Discovery.GetOpenidConfiguration(ctx)
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/)) has its own README, an example and tests.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `discovery` | GET | `/.well-known/openid-configuration` | OIDC discovery document. |
| `discovery` | GET | `/.well-known/jwks.json` | JSON Web Key Set (RS256) to verify id_token/JWT. |
| `token` | POST | `/token` | Exchange authorization code (grant_type=authorization_code). |
| `token` | POST | `/token` | Refresh tokens (grant_type=refresh_token, rotating). |
| `token` | POST | `/token` | Machine token for a service account (grant_type=client_credentials). |
| `token` | POST | `/token` | Poll device flow (grant_type=urn:ietf:params:oauth:grant-type:device_code); authorization_pending / slow_down while waiting. |
| `token` | POST | `/introspect` | RFC 7662 token introspection (client authentication required). |
| `token` | POST | `/revoke` | RFC 7009 revoke access/refresh token of this client. |
| `userinfo` | GET | `/userinfo` | OIDC UserInfo for the access token (Bearer). |
| `registration` | POST | `/register` | RFC 7591 dynamic registration of a PUBLIC client (token_endpoint_auth_method none only; no secret issued). Rate-limited 10/60 s. |
| `device` | POST | `/device_authorization` | RFC 8628 start device/CLI login: returns device_code, user_code (XXXX-XXXX), verification_uri, expires_in (600 s default), interval (5 s default). |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error":"<oauth_error_code>","error_description":"…"} (RFC 6749/7591), ví dụ invalid_token, invalid_client, unsupported_grant_type, authorization_pending, slow_down, invalid_client_metadata`.
## Limits

Per-IP throttles per endpoint (e.g. /register 10 per 60 s); 429 on excess.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)
