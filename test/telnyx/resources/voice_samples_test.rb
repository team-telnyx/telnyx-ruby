# frozen_string_literal: true

require_relative "../test_helper"

class Telnyx::Test::Resources::VoiceSamplesTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.voice_samples.create(
        audio_file: StringIO.new("Example data"),
        language: "en",
        name: "Narrator sample"
      )

    assert_pattern do
      response => Telnyx::VoiceSampleResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::VoiceSampleData | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.voice_samples.retrieve("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Telnyx::VoiceSampleResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::VoiceSampleData | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.voice_samples.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::VoiceSampleData
    end

    assert_pattern do
      row => {
        id: String | nil,
        created_at: Time | nil,
        duration_s: Float | nil,
        language: String | nil,
        name: String | nil,
        record_type: Telnyx::VoiceSampleData::RecordType | nil,
        ref_text: String | nil,
        size: Integer | nil,
        source: Telnyx::VoiceSampleData::Source | nil,
        updated_at: Time | nil
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.voice_samples.delete("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => nil
    end
  end

  def test_from_clone_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.voice_samples.from_clone(voice_clone_id: "660f9511-f3ac-52e5-b827-557766551111")

    assert_pattern do
      response => Telnyx::VoiceSampleResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::VoiceSampleData | nil
      }
    end
  end

  def test_retrieve_audio
    skip("Mock server tests are disabled")

    response = @telnyx.voice_samples.retrieve_audio("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => StringIO
    end
  end

  def test_retrieve_reference
    skip("Mock server tests are disabled")

    response = @telnyx.voice_samples.retrieve_reference("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Telnyx::Models::VoiceSampleRetrieveReferenceResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data | nil
      }
    end
  end
end
