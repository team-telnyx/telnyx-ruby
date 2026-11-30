# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::AI::Sandboxes::FilesTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.ai.sandboxes.files.create(
        "sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e",
        path: "/",
        body: StringIO.new("Example data")
      )

    assert_pattern do
      response => Telnyx::Models::AI::Sandboxes::FileCreateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::AI::Sandboxes::FileEntry
      }
    end
  end

  def test_list_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.files.list("sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e", path: "/")

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::AI::Sandboxes::FileEntry
    end

    assert_pattern do
      row => {
        modified_at: Time,
        name: String,
        path: String,
        size_bytes: Integer,
        type: Telnyx::AI::Sandboxes::FileEntry::Type
      }
    end
  end

  def test_delete_all_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.files.delete_all("sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e", path: "/")

    assert_pattern do
      response => nil
    end
  end
end
