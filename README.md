<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud ID SDK: Sign in with HiTechCloud ID through OAuth 2.0 and OpenID Connect, from 11 languages"></p>

# HiTechCloud ID SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for HiTechCloud ID, the OAuth 2.0 and OpenID Connect server of the HiTechCloud products. For web apps, command line tools and services that need a signed-in user or a service token. You need a registered client; PKCE with S256 is mandatory for the authorization code flow.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-id-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-id-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="The flows you can use: Authorization code; Service accounts; Device flow; Check and revoke; One API in 11 languages; No key in the client"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Redirect → User agrees → Exchange → Read the profile"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-id-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-id-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://iam.hitechcloud.vn/api/v1/sso/oauth2` |
| Authentication | Client ID in the form body, with a secret or PKCE; no key in the SDK client |
| Portal (keys, settings) | <https://iam.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/hitechcloud-id/tong-quan> |
| Laravel package | [hitechcloudvn/hitechcloud-id-laravel](https://github.com/hitechcloudvn/hitechcloud-id-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-id-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-id-sdk/releases/download/v0.2.1/hitechcloud-id-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-id @ git+https://github.com/hitechcloudvn/hitechcloud-id-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-id-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/id-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/id-sdk)) |
| Java 17+ | download `hitechcloud-id-0.2.1.jar` from the release (Maven `vn.hitechcloud:hitechcloud-id:0.2.1` once published) |
| C# / .NET 8 | download `HiTechCloud.Id.0.2.1.nupkg` from the release (`dotnet add package HiTechCloud.Id` once published) |
| Ruby 3.1+ | `gem "hitechcloud-id", git: "https://github.com/hitechcloudvn/hitechcloud-id-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-id` ([crates.io](https://crates.io/crates/hitechcloud-id)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-id-kotlin:0.2.1")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-id-sdk.git", from: "0.2.1")`, product `HiTechCloudId` |
| Dart 3.3+ / Flutter | `hitechcloud_id: {git: {url: https://github.com/hitechcloudvn/hitechcloud-id-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_id` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Id } from "hitechcloud-id";

const client = new Id();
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

**Kotlin**

```kotlin
val client = Id() // reads HITECHCLOUD_ID_*
val result = client.discovery.getOpenidConfiguration() // suspend
```

**Swift**

```swift
let client = try Id() // reads HITECHCLOUD_ID_*
let result = try await client.discovery.getOpenidConfiguration()
```

**Dart / Flutter**

```dart
final client = Id(); // reads HITECHCLOUD_ID_*
final result = await client.discovery.getOpenidConfiguration();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_ID_URL` | Base URL (default `https://iam.hitechcloud.vn/api/v1/sso/oauth2`) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> The token, introspect, revoke and device authorization endpoints identify the client by `client_id` (plus `client_secret` for confidential clients) in the form body, or by PKCE alone for public clients. HTTP Basic is not accepted. `/userinfo` uses `Authorization: Bearer <access_token>`.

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

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error":"<oauth_error_code>","error_description":"…"}` (RFC 6749/7591), for example `invalid_token`, `invalid_client`, `unsupported_grant_type`, `authorization_pending`, `slow_down` or `invalid_client_metadata`.

## Limits

Each endpoint is limited per IP, for example 10 calls to `/register` in 60 seconds; more than that returns `429`.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
