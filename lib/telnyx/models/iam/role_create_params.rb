# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Roles#create
      class RoleCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute name
        #   The role's name, unique in the organization without regard to case.
        #
        #   @return [String]
        required :name, String

        # @!attribute description
        #   What the role is for.
        #
        #   @return [String, nil]
        optional :description, String, nil?: true

        # @!method initialize(name:, description: nil, request_options: {})
        #   @param name [String] The role's name, unique in the organization without regard to case.
        #
        #   @param description [String, nil] What the role is for.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
