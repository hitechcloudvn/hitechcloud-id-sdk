# hitechcloud-id (Ruby)

Official Ruby SDK for HiTechCloud ID (OAuth 2.0 / OpenID Connect). Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-id", git: "https://github.com/hitechcloudvn/hitechcloud-id-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/id"

client = HiTechCloudId::Client.new # reads HITECHCLOUD_ID_URL
```

Errors inherit from `HiTechCloudId::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
