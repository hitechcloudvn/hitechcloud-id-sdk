# frozen_string_literal: true

require_relative "lib/hitechcloud/id/version"

Gem::Specification.new do |spec|
  spec.name = "hitechcloud-id"
  spec.version = HiTechCloudId::VERSION
  spec.authors = ["HiTechCloud"]
  spec.summary = "Official Ruby SDK for HiTechCloud ID (OAuth 2.0 / OpenID Connect)"
  spec.description = "Ruby client for HiTechCloud ID (OAuth 2.0 / OpenID Connect) with request signing, retries and typed errors."
  spec.homepage = "https://github.com/hitechcloudvn/hitechcloud-id-sdk"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"
  spec.metadata = {
    "source_code_uri" => "https://github.com/hitechcloudvn/hitechcloud-id-sdk",
    "documentation_uri" => "https://developers.hitechcloud.vn/sdk",
    "rubygems_mfa_required" => "true"
  }
  spec.files = Dir["lib/**/*.rb", "README.md"]
  spec.require_paths = ["lib"]
end
