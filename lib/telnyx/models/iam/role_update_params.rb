# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Roles#update
      class RoleUpdateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute description
        #   The role's new description.
        #
        #   @return [String, nil]
        optional :description, String, nil?: true

        # @!attribute name
        #   The role's new name, unique in the organization without regard to case.
        #
        #   @return [String, nil]
        optional :name, String

        # @!method initialize(id:, description: nil, name: nil, request_options: {})
        #   @param id [String]
        #
        #   @param description [String, nil] The role's new description.
        #
        #   @param name [String] The role's new name, unique in the organization without regard to case.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
