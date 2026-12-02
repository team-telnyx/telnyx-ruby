# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Actions#list
      class IamAction < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   The action ID, `<resource>.<verb>`.
        #
        #   @return [String]
        required :id, String

        # @!attribute description
        #   What the action allows.
        #
        #   @return [String]
        required :description, String

        # @!attribute endpoints
        #   The operations that declare this action.
        #
        #   @return [Array<Telnyx::Models::Iam::IamAction::Endpoint>]
        required :endpoints, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Iam::IamAction::Endpoint] }

        # @!attribute product_id
        #   The product the action belongs to.
        #
        #   @return [String, nil]
        required :product_id, String, nil?: true

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamAction::RecordType]
        required :record_type, enum: -> { Telnyx::Iam::IamAction::RecordType }

        # @!method initialize(id:, description:, endpoints:, product_id:, record_type:)
        #   @param id [String] The action ID, `<resource>.<verb>`.
        #
        #   @param description [String] What the action allows.
        #
        #   @param endpoints [Array<Telnyx::Models::Iam::IamAction::Endpoint>] The operations that declare this action.
        #
        #   @param product_id [String, nil] The product the action belongs to.
        #
        #   @param record_type [Symbol, Telnyx::Models::Iam::IamAction::RecordType] Identifies the type of the resource.

        class Endpoint < Telnyx::Internal::Type::BaseModel
          # @!attribute http_method
          #   The HTTP method of the operation, or `null` when the route accepts every method.
          #
          #   @return [String, nil]
          required :http_method, String, api_name: :method, nil?: true

          # @!attribute path
          #   The path of the operation, with its parameters in braces. A route that matches a
          #   path prefix or a pattern shows the prefix or the pattern.
          #
          #   @return [String]
          required :path, String

          # @!method initialize(http_method:, path:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::IamAction::Endpoint} for more details.
          #
          #   @param http_method [String, nil] The HTTP method of the operation, or `null` when the route accepts every method.
          #
          #   @param path [String] The path of the operation, with its parameters in braces. A route that matches a
        end

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::Iam::IamAction#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          ACTION = :action

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    IamAction = Iam::IamAction
  end
end
