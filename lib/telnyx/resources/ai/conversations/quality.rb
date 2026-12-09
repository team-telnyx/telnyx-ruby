# frozen_string_literal: true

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
          #
          # @overload list(assistant_id: nil, assistant_version_id: nil, ended_at_gte: nil, ended_at_lte: nil, page_number: nil, page_size: nil, request_options: {})
          #
          # @param assistant_id [String] Only calls handled by this assistant.
          #
          # @param assistant_version_id [String] Only calls that ran this assistant version.
          #
          # @param ended_at_gte [Time] Only calls that ended at or after this time (ISO 8601).
          #
          # @param ended_at_lte [Time] Only calls that ended at or before this time (ISO 8601).
          #
          # @param page_number [Integer] Page number (1-based).
          #
          # @param page_size [Integer] Records per page.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::AI::Conversations::ConversationQuality>]
          #
          # @see Telnyx::Models::AI::Conversations::QualityListParams
          def list(params = {})
            parsed, options = Telnyx::AI::Conversations::QualityListParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "ai/conversations/quality",
              query: query.transform_keys(
                ended_at_gte: "ended_at[gte]",
                ended_at_lte: "ended_at[lte]",
                page_number: "page[number]",
                page_size: "page[size]"
              ),
              page: Telnyx::Internal::DefaultFlatPagination,
              model: Telnyx::AI::Conversations::ConversationQuality,
              options: options
            )
          end

          # Retrieve the per-call quality record of an AI Assistant voice call. See
          # [Call quality signals](https://developers.telnyx.com/docs/inference/ai-insights/call-quality)
          # for definitions.
          #
          # @overload get(conversation_id, request_options: {})
          #
          # @param conversation_id [String] ID of the conversation.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AI::Conversations::QualityGetResponse]
          #
          # @see Telnyx::Models::AI::Conversations::QualityGetParams
          def get(conversation_id, params = {})
            @client.request(
              method: :get,
              path: ["ai/conversations/%1$s/quality", conversation_id],
              model: Telnyx::Models::AI::Conversations::QualityGetResponse,
              options: params[:request_options]
            )
          end

          # @api private
          #
          # @param client [Telnyx::Client]
          def initialize(client:)
            @client = client
          end
        end
      end
    end
  end
end
