# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::AgentGateways::CaCertificatesTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_gateways.ca_certificates.create(
        "4c11a359-ce65-4daf-b754-af9e2f321c20",
        certificate: "-----BEGIN CERTIFICATE-----\nMIID...\n-----END CERTIFICATE-----\n",
        name: "corp-ca"
      )

    assert_pattern do
      response => Telnyx::AgentGateways::AgentGatewayCaCertificateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::AgentGateways::AgentGatewayCaCertificate
      }
    end
  end

  def test_retrieve_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_gateways.ca_certificates.retrieve(
        "57be77cf-dd91-4fe6-8465-7f9d92bfec59",
        instance_id: "4c11a359-ce65-4daf-b754-af9e2f321c20"
      )

    assert_pattern do
      response => Telnyx::AgentGateways::AgentGatewayCaCertificateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::AgentGateways::AgentGatewayCaCertificate
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.agent_gateways.ca_certificates.list("4c11a359-ce65-4daf-b754-af9e2f321c20")

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::AgentGateways::AgentGatewayCaCertificate
    end

    assert_pattern do
      row => {
        id: String,
        certificate: String,
        created_at: Time,
        expires_at: Time,
        fingerprint_sha256: String,
        name: String
      }
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_gateways.ca_certificates.delete(
        "57be77cf-dd91-4fe6-8465-7f9d92bfec59",
        instance_id: "4c11a359-ce65-4daf-b754-af9e2f321c20"
      )

    assert_pattern do
      response => Telnyx::AgentGateways::AgentGatewayCaCertificateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::AgentGateways::AgentGatewayCaCertificate
      }
    end
  end
end
