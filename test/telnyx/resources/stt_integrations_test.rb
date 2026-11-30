# frozen_string_literal: true

require_relative "../test_helper"

class Telnyx::Test::Resources::SttIntegrationsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.stt_integrations.create(
        models: [{name: "v1"}],
        name: "my-transcription-engine",
        websocket_url: "wss://stt.example.com/stream"
      )

    assert_pattern do
      response => Telnyx::CommunitySttEngine
    end

    assert_pattern do
      response => {
        id: String,
        default_model: String,
        models: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngineModel]),
        name: String,
        organization_id: String,
        status: Telnyx::CommunitySttEngineStatus,
        user_id: String,
        visibility: Telnyx::CommunitySttEngineVisibility,
        websocket_url: String,
        connect_timeout_ms: Integer | nil,
        contact_email: String | nil,
        created_at: Time | nil,
        data_retention_policy_url: String | nil,
        documentation_url: String | nil,
        fallback_engine: String | nil,
        review_notes: String | nil,
        review_status: Telnyx::CommunitySttEngine::ReviewStatus | nil,
        reviewed_at: Time | nil,
        supported_encodings: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        supported_sample_rates: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        updated_at: Time | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.stt_integrations.retrieve("id")

    assert_pattern do
      response => Telnyx::CommunitySttEngine
    end

    assert_pattern do
      response => {
        id: String,
        default_model: String,
        models: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngineModel]),
        name: String,
        organization_id: String,
        status: Telnyx::CommunitySttEngineStatus,
        user_id: String,
        visibility: Telnyx::CommunitySttEngineVisibility,
        websocket_url: String,
        connect_timeout_ms: Integer | nil,
        contact_email: String | nil,
        created_at: Time | nil,
        data_retention_policy_url: String | nil,
        documentation_url: String | nil,
        fallback_engine: String | nil,
        review_notes: String | nil,
        review_status: Telnyx::CommunitySttEngine::ReviewStatus | nil,
        reviewed_at: Time | nil,
        supported_encodings: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        supported_sample_rates: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        updated_at: Time | nil
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @telnyx.stt_integrations.update("id")

    assert_pattern do
      response => Telnyx::CommunitySttEngine
    end

    assert_pattern do
      response => {
        id: String,
        default_model: String,
        models: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngineModel]),
        name: String,
        organization_id: String,
        status: Telnyx::CommunitySttEngineStatus,
        user_id: String,
        visibility: Telnyx::CommunitySttEngineVisibility,
        websocket_url: String,
        connect_timeout_ms: Integer | nil,
        contact_email: String | nil,
        created_at: Time | nil,
        data_retention_policy_url: String | nil,
        documentation_url: String | nil,
        fallback_engine: String | nil,
        review_notes: String | nil,
        review_status: Telnyx::CommunitySttEngine::ReviewStatus | nil,
        reviewed_at: Time | nil,
        supported_encodings: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        supported_sample_rates: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        updated_at: Time | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.stt_integrations.list

    assert_pattern do
      response => Telnyx::Models::SttIntegrationListResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngine]),
        meta: Telnyx::CommunitySttEngineListMeta
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.stt_integrations.delete("id")

    assert_pattern do
      response => nil
    end
  end

  def test_disable
    skip("Mock server tests are disabled")

    response = @telnyx.stt_integrations.disable("id")

    assert_pattern do
      response => Telnyx::CommunitySttEngine
    end

    assert_pattern do
      response => {
        id: String,
        default_model: String,
        models: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngineModel]),
        name: String,
        organization_id: String,
        status: Telnyx::CommunitySttEngineStatus,
        user_id: String,
        visibility: Telnyx::CommunitySttEngineVisibility,
        websocket_url: String,
        connect_timeout_ms: Integer | nil,
        contact_email: String | nil,
        created_at: Time | nil,
        data_retention_policy_url: String | nil,
        documentation_url: String | nil,
        fallback_engine: String | nil,
        review_notes: String | nil,
        review_status: Telnyx::CommunitySttEngine::ReviewStatus | nil,
        reviewed_at: Time | nil,
        supported_encodings: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        supported_sample_rates: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        updated_at: Time | nil
      }
    end
  end

  def test_enable
    skip("Mock server tests are disabled")

    response = @telnyx.stt_integrations.enable("id")

    assert_pattern do
      response => Telnyx::CommunitySttEngine
    end

    assert_pattern do
      response => {
        id: String,
        default_model: String,
        models: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngineModel]),
        name: String,
        organization_id: String,
        status: Telnyx::CommunitySttEngineStatus,
        user_id: String,
        visibility: Telnyx::CommunitySttEngineVisibility,
        websocket_url: String,
        connect_timeout_ms: Integer | nil,
        contact_email: String | nil,
        created_at: Time | nil,
        data_retention_policy_url: String | nil,
        documentation_url: String | nil,
        fallback_engine: String | nil,
        review_notes: String | nil,
        review_status: Telnyx::CommunitySttEngine::ReviewStatus | nil,
        reviewed_at: Time | nil,
        supported_encodings: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        supported_sample_rates: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        updated_at: Time | nil
      }
    end
  end

  def test_replace
    skip("Mock server tests are disabled")

    response = @telnyx.stt_integrations.replace("id")

    assert_pattern do
      response => Telnyx::CommunitySttEngine
    end

    assert_pattern do
      response => {
        id: String,
        default_model: String,
        models: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngineModel]),
        name: String,
        organization_id: String,
        status: Telnyx::CommunitySttEngineStatus,
        user_id: String,
        visibility: Telnyx::CommunitySttEngineVisibility,
        websocket_url: String,
        connect_timeout_ms: Integer | nil,
        contact_email: String | nil,
        created_at: Time | nil,
        data_retention_policy_url: String | nil,
        documentation_url: String | nil,
        fallback_engine: String | nil,
        review_notes: String | nil,
        review_status: Telnyx::CommunitySttEngine::ReviewStatus | nil,
        reviewed_at: Time | nil,
        supported_encodings: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        supported_sample_rates: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        updated_at: Time | nil
      }
    end
  end

  def test_retrieve_discoverable
    skip("Mock server tests are disabled")

    response = @telnyx.stt_integrations.retrieve_discoverable

    assert_pattern do
      response => Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse::Data]),
        meta: Telnyx::CommunitySttEngineListMeta
      }
    end
  end
end
