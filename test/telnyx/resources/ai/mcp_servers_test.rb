# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::AI::McpServersTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.ai.mcp_servers.create(name: "Name", type: "Type", url: "Url")

    assert_pattern do
      response => Telnyx::AI::McpServer
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        type: String,
        url: String,
        allowed_tools: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        api_key_ref: String | nil,
        store_fields_as_variables: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::AI::McpStoreFieldMapping]) | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.ai.mcp_servers.retrieve("mcp_server_id")

    assert_pattern do
      response => Telnyx::AI::McpServer
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        type: String,
        url: String,
        allowed_tools: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        api_key_ref: String | nil,
        store_fields_as_variables: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::AI::McpStoreFieldMapping]) | nil
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @telnyx.ai.mcp_servers.update("mcp_server_id")

    assert_pattern do
      response => Telnyx::AI::McpServer
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        name: String,
        type: String,
        url: String,
        allowed_tools: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        api_key_ref: String | nil,
        store_fields_as_variables: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::AI::McpStoreFieldMapping]) | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.ai.mcp_servers.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPaginationTopLevelArray
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::AI::McpServer
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        name: String,
        type: String,
        url: String,
        allowed_tools: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        api_key_ref: String | nil,
        store_fields_as_variables: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::AI::McpStoreFieldMapping]) | nil
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.ai.mcp_servers.delete("mcp_server_id")

    assert_pattern do
      response => nil
    end
  end
end
