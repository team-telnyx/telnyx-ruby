# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::APIKeys#list
      class IamAPIKey < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   The API key's ID, starting with `KEY`. It is the part of the key before the `_`.
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #   When the key was created.
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute expires_at
        #   When the key expires. `null` for a key that never expires.
        #
        #   @return [Time, nil]
        required :expires_at, Time, nil?: true

        # @!attribute last_used_at
        #   When the key last authenticated a request. `null` until it is used.
        #
        #   @return [Time, nil]
        required :last_used_at, Time, nil?: true

        # @!attribute organization_id
        #   The organization the key belongs to.
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamAPIKey::RecordType]
        required :record_type, enum: -> { Telnyx::Iam::IamAPIKey::RecordType }

        # @!attribute status
        #   The key's status.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamAPIKey::Status]
        required :status, enum: -> { Telnyx::Iam::IamAPIKey::Status }

        # @!attribute tags
        #   Labels the key's user set on it.
        #
        #   @return [Array<String>]
        required :tags, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute updated_at
        #   When the key was last changed.
        #
        #   @return [Time]
        required :updated_at, Time

        # @!attribute user_id
        #   The user the key belongs to.
        #
        #   @return [String]
        required :user_id, String

        # @!method initialize(id:, created_at:, expires_at:, last_used_at:, organization_id:, record_type:, status:, tags:, updated_at:, user_id:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Iam::IamAPIKey} for more details.
        #
        #   @param id [String] The API key's ID, starting with `KEY`. It is the part of the key before the `_`.
        #
        #   @param created_at [Time] When the key was created.
        #
        #   @param expires_at [Time, nil] When the key expires. `null` for a key that never expires.
        #
        #   @param last_used_at [Time, nil] When the key last authenticated a request. `null` until it is used.
        #
        #   @param organization_id [String] The organization the key belongs to.
        #
        #   @param record_type [Symbol, Telnyx::Models::Iam::IamAPIKey::RecordType] Identifies the type of the resource.
        #
        #   @param status [Symbol, Telnyx::Models::Iam::IamAPIKey::Status] The key's status.
        #
        #   @param tags [Array<String>] Labels the key's user set on it.
        #
        #   @param updated_at [Time] When the key was last changed.
        #
        #   @param user_id [String] The user the key belongs to.

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::Iam::IamAPIKey#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          API_KEY = :api_key

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The key's status.
        #
        # @see Telnyx::Models::Iam::IamAPIKey#status
        module Status
          extend Telnyx::Internal::Type::Enum

          ACTIVE = :active
          INACTIVE = :inactive
          EXPIRED = :expired
          DELETED = :deleted

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    IamAPIKey = Iam::IamAPIKey
  end
end
