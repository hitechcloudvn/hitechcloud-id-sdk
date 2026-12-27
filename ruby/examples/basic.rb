# frozen_string_literal: true

# Credentials come from HITECHCLOUD_ID_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/id"

client = HiTechCloudId::Client.new
begin
  puts client.discovery.get_openid_configuration.inspect
rescue HiTechCloudId::Error => e
  warn "#{e.class}: #{e.message}"
end
