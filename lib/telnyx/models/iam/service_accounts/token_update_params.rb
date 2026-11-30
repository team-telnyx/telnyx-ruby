# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        # @see Telnyx::Resources::Iam::ServiceAccounts::Tokens#update
        class TokenUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute token_id
          #
          #   @return [String]
          required :token_id, String

          # @!attribute name
          #   The token's name, unique among the service account's tokens.
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute tags
          #   Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
          #
          #   @return [Array<String>, nil]
          optional :tags, Telnyx::Internal::Type::ArrayOf[String]

          # @!method initialize(id:, token_id:, name: nil, tags: nil, request_options: {})
          #   @param id [String]
          #
          #   @param token_id [String]
          #
          #   @param name [String] The token's name, unique among the service account's tokens.
          #
          #   @param tags [Array<String>] Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
