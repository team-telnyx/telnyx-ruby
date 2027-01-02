# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        # @see Telnyx::Resources::Iam::ServiceAccounts::Tokens#create
        class TokenCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute name
          #   The token's name, unique among the service account's tokens.
          #
          #   @return [String]
          required :name, String

          # @!attribute expires_at
          #   When the token expires, in the future. Leave it out for a token that never
          #   expires. When IAM lifetime enforcement applies, creation requires an explicit
          #   expiry within service_account_token_rules.max_lifetime_days from creation.
          #   Existing tokens are not rewritten.
          #
          #   @return [Time, nil]
          optional :expires_at, Time, nil?: true

          # @!attribute tags
          #   Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
          #
          #   @return [Array<String>, nil]
          optional :tags, Telnyx::Internal::Type::ArrayOf[String]

          # @!method initialize(id:, name:, expires_at: nil, tags: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::ServiceAccounts::TokenCreateParams} for more details.
          #
          #   @param id [String]
          #
          #   @param name [String] The token's name, unique among the service account's tokens.
          #
          #   @param expires_at [Time, nil] When the token expires, in the future. Leave it out for a token that never expir
          #
          #   @param tags [Array<String>] Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
