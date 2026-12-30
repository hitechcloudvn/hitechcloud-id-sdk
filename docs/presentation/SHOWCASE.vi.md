<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud ID"></p>

# Showcase: SDK HiTechCloud ID

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Đăng nhập bằng HiTechCloud ID qua OAuth 2.0 và OpenID Connect, từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-id-sdk-vi.pptx) · [PDF](hitechcloud-id-sdk-vi.pdf)

## Gọi token không bị bất ngờ

| Trước đây | Với dự án này |
| --- | --- |
| Dự án nào cũng tự viết đổi token và làm mới token | Mỗi loại grant một hàm có kiểu, lỗi OAuth cũng có kiểu |
| Địa chỉ endpoint được chép vào tệp cấu hình | getOpenidConfiguration lấy địa chỉ từ chính máy chủ |
| Mỗi ngôn ngữ trong công ty lại phải viết một client riêng | Một manifest sinh ra 11 client cùng nhóm hàm, cùng cách hoạt động |
| Mỗi script xử lý hết giờ và giới hạn tần suất một kiểu | Hết giờ sau 30 giây, thử lại tối đa 3 lần, lỗi có kiểu ở mọi ngôn ngữ |

## Các luồng dùng được

<img src="images/features-vi.png" alt="Authorization code; Tài khoản dịch vụ; Luồng thiết bị; Kiểm tra và thu hồi; Một API, 11 ngôn ngữ; Client không giữ khoá">

## Đăng nhập một người dùng

<img src="images/flow-vi.png" alt="Chuyển hướng → Người dùng đồng ý → Đổi mã → Đọc hồ sơ">

## Kho mã gồm những gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 11 endpoint |
| Nhóm endpoint: 5 | discovery, token, userinfo, registration, device |
| hitechcloud-id-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Gọi API lần đầu trong vài phút

1. Đăng ký OAuth client và ghi lại client ID
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/id-sdk
cargo add hitechcloud-id

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-id-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Trước khi chạy thật

- **Không có hàm authorize.** Bước chuyển hướng trình duyệt nằm ngoài SDK: bạn tự tạo liên kết và cặp PKCE
- **Không dùng HTTP Basic.** Client ID và secret gửi trong thân form; client công khai dùng PKCE, không có secret
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-id-sdk-vi.pdf)
