<p align="center"><img src="images/banner-en.png" alt="HiTechCloud ID SDK"></p>

# HiTechCloud ID SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Sign in with HiTechCloud ID through OAuth 2.0 and OpenID Connect, from 11 languages.

Download: [PowerPoint](hitechcloud-id-sdk-en.pptx) · [PDF](hitechcloud-id-sdk-en.pdf)

## Token calls without surprises

| Before | With this project |
| --- | --- |
| Every project writes its own token exchange and refresh | One typed method per grant, with typed OAuth errors |
| Endpoint addresses are copied into configuration | getOpenidConfiguration returns them from the server |
| Each language in the company needs its own client code | One manifest generates 11 clients with the same groups and behaviour |
| Timeouts and rate limits are handled differently in every script | 30 s timeout, up to 3 retries and typed errors in every language |

## The flows you can use

<img src="images/features-en.png" alt="Authorization code; Service accounts; Device flow; Check and revoke; One API in 11 languages; No key in the client">

## Signing a user in

<img src="images/flow-en.png" alt="Redirect → User agrees → Exchange → Read the profile">

## What the repository contains

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 11 endpoints |
| Endpoint groups: 5 | discovery, token, userinfo, registration, device |
| hitechcloud-id-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## First call in a few minutes

1. Register an OAuth client and note its client ID
2. Install the package for your language, see the Install table
3. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/id-sdk
cargo add hitechcloud-id

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-id-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Before you go live

- **No authorize helper.** The browser redirect is not part of the SDK: build the link and the PKCE pair yourself
- **No HTTP Basic.** Client ID and secret are sent in the form body; public clients use PKCE without a secret
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-id-sdk-en.pdf)
