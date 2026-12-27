> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud ID (OAuth 2.0 / OpenID Connect)

[![CI](https://github.com/hitechcloudvn/hitechcloud-id-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-id-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

HiTechCloud ID là máy chủ OAuth 2.0 / OpenID Connect của hệ sinh thái HiTechCloud: Authorization Code + PKCE (bắt buộc S256), refresh token, client credentials (service account), luồng thiết bị, đăng ký client động, userinfo, introspect và thu hồi.

Bộ SDK chính thức cho **HiTechCloud ID (OAuth 2.0 / OpenID Connect)** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 11 endpoint trong 5 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://iam.hitechcloud.vn/api/v1/sso/oauth2` |
| Xác thực | Không cần (endpoint công khai) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://iam.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/hitechcloud-id/tong-quan> |
| Package Laravel | [hitechcloudvn/hitechcloud-id-laravel](https://github.com/hitechcloudvn/hitechcloud-id-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_ID_URL` | URL gốc (mặc định `https://iam.hitechcloud.vn/api/v1/sso/oauth2`) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-id-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-id-sdk/releases/download/v0.2.0/hitechcloud-id-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-id @ git+https://github.com/hitechcloudvn/hitechcloud-id-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-id-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/id-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/id-sdk)) |
| Java 17+ | tải `hitechcloud-id-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-id:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Id.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.Id` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-id", git: "https://github.com/hitechcloudvn/hitechcloud-id-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-id` ([crates.io](https://crates.io/crates/hitechcloud-id)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-id-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-id-sdk.git", from: "0.2.0")`, product `HiTechCloudId` |
| Dart 3.3+ / Flutter | `hitechcloud_id: {git: {url: https://github.com/hitechcloudvn/hitechcloud-id-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_id` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `discovery` | GET | `/.well-known/openid-configuration` | Tài liệu discovery OIDC. |
| `discovery` | GET | `/.well-known/jwks.json` | Bộ khoá JWKS (RS256) để xác minh id_token. |
| `token` | POST | `/token` | Đổi code lấy token (grant_type=authorization_code). |
| `token` | POST | `/token` | Làm mới token (grant_type=refresh_token). |
| `token` | POST | `/token` | Token máy cho service account (grant_type=client_credentials). |
| `token` | POST | `/token` | Hỏi kết quả luồng thiết bị; trả authorization_pending / slow_down khi chưa xong. |
| `token` | POST | `/introspect` | Kiểm tra token RFC 7662 (cần xác thực client). |
| `token` | POST | `/revoke` | Thu hồi token RFC 7009 của chính client. |
| `userinfo` | GET | `/userinfo` | Thông tin người dùng theo access token (Bearer). |
| `registration` | POST | `/register` | Đăng ký động RFC 7591 client công khai (chỉ none, không cấp secret). Giới hạn 10 lượt/60 s. |
| `device` | POST | `/device_authorization` | Bắt đầu đăng nhập thiết bị/CLI RFC 8628: trả device_code, user_code (XXXX-XXXX), verification_uri, expires_in (mặc định 600 s), interval (mặc định 5 s). |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

Giới hạn theo IP từng endpoint (ví dụ /register 10 lượt/60 s); vượt trả 429.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
