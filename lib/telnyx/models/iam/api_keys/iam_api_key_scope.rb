# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module APIKeys
        # @see Telnyx::Resources::Iam::APIKeys::Scopes#list
        class IamAPIKeyScope < Telnyx::Internal::Type::BaseModel
          # @!attribute id
          #   The scope statement's ID.
          #
          #   @return [String]
          required :id, String

          # @!attribute actions
          #   Action IDs, wildcards such as `number_order.*`, or `*`.
          #
          #   @return [Array<String>]
          required :actions, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute api_key_id
          #   The API key the statement narrows.
          #
          #   @return [String]
          required :api_key_id, String

          # @!attribute created_at
          #   When the statement was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute effect
          #   Whether the statement allows or denies its actions to the key.
          #
          #   @return [Symbol, Telnyx::Models::Iam::APIKeys::IamAPIKeyScope::Effect]
          required :effect, enum: -> { Telnyx::Iam::APIKeys::IamAPIKeyScope::Effect }

          # @!attribute record_type
          #   Identifies the type of the resource.
          #
          #   @return [Symbol, Telnyx::Models::Iam::APIKeys::IamAPIKeyScope::RecordType]
          required :record_type, enum: -> { Telnyx::Iam::APIKeys::IamAPIKeyScope::RecordType }

          # @!attribute updated_at
          #   When the statement was last changed.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, actions:, api_key_id:, created_at:, effect:, record_type:, updated_at:)
          #   @param id [String] The scope statement's ID.
          #
          #   @param actions [Array<String>] Action IDs, wildcards such as `number_order.*`, or `*`.
          #
          #   @param api_key_id [String] The API key the statement narrows.
          #
          #   @param created_at [Time] When the statement was created.
          #
          #   @param effect [Symbol, Telnyx::Models::Iam::APIKeys::IamAPIKeyScope::Effect] Whether the statement allows or denies its actions to the key.
          #
          #   @param record_type [Symbol, Telnyx::Models::Iam::APIKeys::IamAPIKeyScope::RecordType] Identifies the type of the resource.
          #
          #   @param updated_at [Time] When the statement was last changed.

          # Whether the statement allows or denies its actions to the key.
          #
          # @see Telnyx::Models::Iam::APIKeys::IamAPIKeyScope#effect
          module Effect
            extend Telnyx::Internal::Type::Enum

            ALLOW = :allow
            DENY = :deny

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Identifies the type of the resource.
          #
          # @see Telnyx::Models::Iam::APIKeys::IamAPIKeyScope#record_type
          module RecordType
            extend Telnyx::Internal::Type::Enum

            API_KEY_SCOPE = :api_key_scope

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
