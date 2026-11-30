# typed: strong

module Telnyx
  module Models
    module Iam
      class RoleCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::RoleCreateParams, Telnyx::Internal::AnyHash)
          end

        # The role's name, unique in the organization without regard to case.
        sig { returns(String) }
        attr_accessor :name

        # What the role is for.
        sig { returns(T.nilable(String)) }
        attr_accessor :description

        sig do
          params(
            name: String,
            description: T.nilable(String),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The role's name, unique in the organization without regard to case.
          name:,
          # What the role is for.
          description: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              name: String,
              description: T.nilable(String),
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
