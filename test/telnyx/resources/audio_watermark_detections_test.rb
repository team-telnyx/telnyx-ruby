# frozen_string_literal: true

require_relative "../test_helper"

class Telnyx::Test::Resources::AudioWatermarkDetectionsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.audio_watermark_detections.create(file: StringIO.new("Example data"))

    assert_pattern do
      response => Telnyx::Models::AudioWatermarkDetectionCreateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data
      }
    end
  end
end
