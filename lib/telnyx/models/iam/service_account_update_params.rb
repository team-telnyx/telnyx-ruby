# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::ServiceAccounts#update
      class ServiceAccountUpdateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute description
        #   What the service account is for.
        #
        #   @return [String, nil]
        optional :description, String, nil?: true

        # @!attribute name
        #   The service account's name, unique among the organization's service accounts.
        #
        #   @return [String, nil]
        optional :name, String

        # @!method initialize(id:, description: nil, name: nil, request_options: {})
        #   @param id [String]
        #
        #   @param description [String, nil] What the service account is for.
        #
        #   @param name [String] The service account's name, unique among the organization's service accounts.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
