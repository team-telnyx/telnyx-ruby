# typed: strong

module Telnyx
  module Models
    module AI
      module Conversations
        class QualityGetResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AI::Conversations::QualityGetResponse,
                Telnyx::Internal::AnyHash
              )
            end

          # Per-call quality record of an AI Assistant voice call. See
          # [Call quality signals](https://developers.telnyx.com/docs/inference/ai-insights/call-quality)
          # for definitions.
          sig { returns(Telnyx::AI::Conversations::ConversationQuality) }
          attr_reader :data

          sig do
            params(
              data: Telnyx::AI::Conversations::ConversationQuality::OrHash
            ).void
          end
          attr_writer :data

          sig do
            params(
              data: Telnyx::AI::Conversations::ConversationQuality::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Per-call quality record of an AI Assistant voice call. See
            # [Call quality signals](https://developers.telnyx.com/docs/inference/ai-insights/call-quality)
            # for definitions.
            data:
          )
          end

          sig do
            override.returns(
              { data: Telnyx::AI::Conversations::ConversationQuality }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
