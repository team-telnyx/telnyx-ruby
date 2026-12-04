# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Conversations
        # @see Telnyx::Resources::AI::Conversations::Quality#get
        class QualityGetResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #   Per-call quality record of an AI Assistant voice call. See
          #   [Call quality signals](https://developers.telnyx.com/docs/inference/ai-insights/call-quality)
          #   for definitions.
          #
          #   @return [Telnyx::Models::AI::Conversations::ConversationQuality]
          required :data, -> { Telnyx::AI::Conversations::ConversationQuality }

          # @!method initialize(data:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Conversations::QualityGetResponse} for more details.
          #
          #   @param data [Telnyx::Models::AI::Conversations::ConversationQuality] Per-call quality record of an AI Assistant voice call. See [Call quality signals
        end
      end
    end
  end
end
