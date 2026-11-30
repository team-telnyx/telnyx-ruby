# frozen_string_literal: true

require_relative "../test_helper"

class Telnyx::Test::Resources::DNSServersTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.dns_servers.create(
        name: "dns-ashburn",
        network_id: "0de011ae-ee53-4df4-ba96-754728eb5aad",
        region_code: "ashburn-va"
      )

    assert_pattern do
      response => Telnyx::Models::DNSServerCreateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::DNSServer | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.dns_servers.retrieve("6a09cdc3-8948-47f0-aa62-74ac943d6c58")

    assert_pattern do
      response => Telnyx::Models::DNSServerRetrieveResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::DNSServer | nil
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @telnyx.dns_servers.update("6a09cdc3-8948-47f0-aa62-74ac943d6c58")

    assert_pattern do
      response => Telnyx::Models::DNSServerUpdateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::DNSServer | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.dns_servers.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::DNSServer
    end

    assert_pattern do
      row => {
        id: String | nil,
        address: String | nil,
        created_at: Time | nil,
        forward_zones: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::DNSForwardZone]) | nil,
        forwarders: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        name: String | nil,
        network_id: String | nil,
        record_type: Telnyx::DNSServer::RecordType | nil,
        region_code: String | nil,
        status: Telnyx::DNSServer::Status | nil,
        updated_at: Time | nil,
        zones: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.dns_servers.delete("6a09cdc3-8948-47f0-aa62-74ac943d6c58")

    assert_pattern do
      response => Telnyx::Models::DNSServerDeleteResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::DNSServer | nil
      }
    end
  end
end
