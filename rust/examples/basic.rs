//! Example: credentials come from `HITECHCLOUD_ID_KEY`.
//! Run with `cargo run --example basic`.

use hitechcloud_id::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.discovery().get_openid_configuration().await?;
    println!("{result}");
    Ok(())
}
