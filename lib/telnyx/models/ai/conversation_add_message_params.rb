# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Conversations#add_message
      class ConversationAddMessageParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute conversation_id
        #   The ID of the conversation
        #
        #   @return [String]
        required :conversation_id, String

        # @!attribute role
        #
        #   @return [String]
        required :role, String

        # @!attribute content
        #
        #   @return [String, nil]
        optional :content, String

        # @!attribute ended_at
        #   When the message turn ended. On user messages, the time end-of-speech was
        #   detected; on assistant messages, the time the response finished. Optional on
        #   message create; null while the message has not ended.
        #
        #   @return [Time, nil]
        optional :ended_at, Time, nil?: true

        # @!attribute metadata
        #
        #   @return [Hash{Symbol=>String, Integer, Boolean, Array<String, Integer, Boolean>}, nil]
        optional :metadata,
                 -> { Telnyx::Internal::Type::HashOf[union: Telnyx::AI::ConversationAddMessageParams::Metadata] }

        # @!attribute name
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute sent_at
        #
        #   @return [Time, nil]
        optional :sent_at, Time

        # @!attribute tool_call_id
        #
        #   @return [String, nil]
        optional :tool_call_id, String

        # @!attribute tool_calls
        #
        #   @return [Array<Hash{Symbol=>Object}>, nil]
        optional :tool_calls,
                 Telnyx::Internal::Type::ArrayOf[Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]]

        # @!attribute tool_choice
        #
        #   @return [String, Hash{Symbol=>Object}, nil]
        optional :tool_choice, union: -> { Telnyx::AI::ConversationAddMessageParams::ToolChoice }

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!method initialize(conversation_id:, role:, content: nil, ended_at: nil, metadata: nil, name: nil, sent_at: nil, tool_call_id: nil, tool_calls: nil, tool_choice: nil, idempotency_key: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::ConversationAddMessageParams} for more details.
        #
        #   @param conversation_id [String] The ID of the conversation
        #
        #   @param role [String]
        #
        #   @param content [String]
        #
        #   @param ended_at [Time, nil] When the message turn ended. On user messages, the time end-of-speech was detect
        #
        #   @param metadata [Hash{Symbol=>String, Integer, Boolean, Array<String, Integer, Boolean>}]
        #
        #   @param name [String]
        #
        #   @param sent_at [Time]
        #
        #   @param tool_call_id [String]
        #
        #   @param tool_calls [Array<Hash{Symbol=>Object}>]
        #
        #   @param tool_choice [String, Hash{Symbol=>Object}]
        #
        #   @param idempotency_key [String]
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

        module Metadata
          extend Telnyx::Internal::Type::Union

          variant String

          variant Integer

          variant Telnyx::Internal::Type::Boolean

          variant -> { Telnyx::Models::AI::ConversationAddMessageParams::Metadata::MetadataArrayValueArray }

          module MetadataArrayValue
            extend Telnyx::Internal::Type::Union

            variant String

            variant Integer

            variant Telnyx::Internal::Type::Boolean

            # @!method self.variants
            #   @return [Array(String, Integer, Boolean)]
          end

          # @!method self.variants
          #   @return [Array(String, Integer, Boolean, Array<String, Integer, Boolean>)]

          # @type [Telnyx::Internal::Type::Converter]
          MetadataArrayValueArray =
            Telnyx::Internal::Type::ArrayOf[union: -> {
              Telnyx::AI::ConversationAddMessageParams::Metadata::MetadataArrayValue
            }]
        end

        module ToolChoice
          extend Telnyx::Internal::Type::Union

          variant String

          variant -> { Telnyx::Models::AI::ConversationAddMessageParams::ToolChoice::ToolChoiceObjectMap }

          # @!method self.variants
          #   @return [Array(String, Hash{Symbol=>Object})]

          # @type [Telnyx::Internal::Type::Converter]
          ToolChoiceObjectMap = Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]
        end
      end
    end
  end
end
