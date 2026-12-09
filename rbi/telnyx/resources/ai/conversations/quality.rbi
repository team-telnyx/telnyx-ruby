# typed: strong

module Telnyx
  module Resources
    class AI
      class Conversations
        # Manage historical AI assistant conversations
        class Quality
          # List per-call quality records of AI Assistant voice calls, newest call first,
          # filtered by assistant, assistant version and the time the call ended. See
          # [Call quality signals](https://developers.telnyx.com/docs/inference/ai-insights/call-quality)
          # for definitions.
          sig do
            params(
              assistant_id: String,
              assistant_version_id: String,
              ended_at_gte: Time,
              ended_at_lte: Time,
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Internal::DefaultFlatPagination[
                Telnyx::AI::Conversations::ConversationQuality
              ]
            )
          end
          def list(
            # Only calls handled by this assistant.
            assistant_id: nil,
            # Only calls that ran this assistant version.
            assistant_version_id: nil,
            # Only calls that ended at or after this time (ISO 8601).
            ended_at_gte: nil,
            # Only calls that ended at or before this time (ISO 8601).
            ended_at_lte: nil,
            # Page number (1-based).
            page_number: nil,
            # Records per page.
            page_size: nil,
            request_options: {}
          )
          end

          # Retrieve the per-call quality record of an AI Assistant voice call. See
          # [Call quality signals](https://developers.telnyx.com/docs/inference/ai-insights/call-quality)
          # for definitions.
          sig do
            params(
              conversation_id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Models::AI::Conversations::QualityGetResponse)
          end
          def get(
            # ID of the conversation.
            conversation_id,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: Telnyx::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
