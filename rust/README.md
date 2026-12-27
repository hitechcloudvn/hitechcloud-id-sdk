# hitechcloud-id (Rust)

Official Rust SDK for HiTechCloud ID (OAuth 2.0 / OpenID Connect). Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-id = { git = "https://github.com/hitechcloudvn/hitechcloud-id-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_id::{Client, Options};

# async fn run() -> Result<(), hitechcloud_id::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_ID_URL
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
