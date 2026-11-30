# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        # @see Telnyx::Resources::Iam::ServiceAccounts::Tokens#create
        class TokenCreateResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data]
          required :data, -> { Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data }

          # @!method initialize(data:)
          #   @param data [Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data]

          # @see Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse#data
          class Data < Telnyx::Internal::Type::BaseModel
            # @!attribute id
            #   The token's ID, starting with `SAT`.
            #
            #   @return [String]
            required :id, String

            # @!attribute token
            #   The token's value, `<id>_<secret>`. It is returned only in this response.
            #
            #   @return [String]
            required :token, String

            # @!attribute created_at
            #   When the token was created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute expires_at
            #   When the token expires. `null` for a token that never expires.
            #
            #   @return [Time, nil]
            required :expires_at, Time, nil?: true

            # @!attribute last_used_at
            #   When the token last authenticated a request. `null` until it is used.
            #
            #   @return [Time, nil]
            required :last_used_at, Time, nil?: true

            # @!attribute name
            #   The token's name, unique among the service account's tokens.
            #
            #   @return [String]
            required :name, String

            # @!attribute record_type
            #   Identifies the type of the resource.
            #
            #   @return [Symbol, Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data::RecordType]
            required :record_type,
                     enum: -> { Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data::RecordType }

            # @!attribute service_account_id
            #   The service account the token belongs to.
            #
            #   @return [String]
            required :service_account_id, String

            # @!attribute status
            #   `inactive` once the token is deactivated, and `expired` once its `expires_at`
            #   has passed.
            #
            #   @return [Symbol, Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data::Status]
            required :status, enum: -> { Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data::Status }

            # @!attribute tags
            #   Labels for grouping and filtering tokens.
            #
            #   @return [Array<String>]
            required :tags, Telnyx::Internal::Type::ArrayOf[String]

            # @!attribute updated_at
            #   When the token was last changed.
            #
            #   @return [Time]
            required :updated_at, Time

            # @!method initialize(id:, token:, created_at:, expires_at:, last_used_at:, name:, record_type:, service_account_id:, status:, tags:, updated_at:)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data} for more
            #   details.
            #
            #   @param id [String] The token's ID, starting with `SAT`.
            #
            #   @param token [String] The token's value, `<id>_<secret>`. It is returned only in this response.
            #
            #   @param created_at [Time] When the token was created.
            #
            #   @param expires_at [Time, nil] When the token expires. `null` for a token that never expires.
            #
            #   @param last_used_at [Time, nil] When the token last authenticated a request. `null` until it is used.
            #
            #   @param name [String] The token's name, unique among the service account's tokens.
            #
            #   @param record_type [Symbol, Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data::RecordType] Identifies the type of the resource.
            #
            #   @param service_account_id [String] The service account the token belongs to.
            #
            #   @param status [Symbol, Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data::Status] `inactive` once the token is deactivated, and `expired` once its `expires_at` ha
            #
            #   @param tags [Array<String>] Labels for grouping and filtering tokens.
            #
            #   @param updated_at [Time] When the token was last changed.

            # Identifies the type of the resource.
            #
            # @see Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data#record_type
            module RecordType
              extend Telnyx::Internal::Type::Enum

              SERVICE_ACCOUNT_TOKEN = :service_account_token

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # `inactive` once the token is deactivated, and `expired` once its `expires_at`
            # has passed.
            #
            # @see Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data#status
            module Status
              extend Telnyx::Internal::Type::Enum

              ACTIVE = :active
              INACTIVE = :inactive
              EXPIRED = :expired

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
