# typed: strong

module Telnyx
  module Models
    IamAction = Iam::IamAction

    module Iam
      class IamAction < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamAction, Telnyx::Internal::AnyHash)
          end

        # The action ID, `<resource>.<verb>`.
        sig { returns(String) }
        attr_accessor :id

        # What the action allows.
        sig { returns(String) }
        attr_accessor :description

        # The operations that declare this action.
        sig { returns(T::Array[Telnyx::Iam::IamAction::Endpoint]) }
        attr_accessor :endpoints

        # The product the action belongs to.
        sig { returns(T.nilable(String)) }
        attr_accessor :product_id

        # Identifies the type of the resource.
        sig { returns(Telnyx::Iam::IamAction::RecordType::TaggedSymbol) }
        attr_accessor :record_type

        sig do
          params(
            id: String,
            description: String,
            endpoints: T::Array[Telnyx::Iam::IamAction::Endpoint::OrHash],
            product_id: T.nilable(String),
            record_type: Telnyx::Iam::IamAction::RecordType::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The action ID, `<resource>.<verb>`.
          id:,
          # What the action allows.
          description:,
          # The operations that declare this action.
          endpoints:,
          # The product the action belongs to.
          product_id:,
          # Identifies the type of the resource.
          record_type:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              description: String,
              endpoints: T::Array[Telnyx::Iam::IamAction::Endpoint],
              product_id: T.nilable(String),
              record_type: Telnyx::Iam::IamAction::RecordType::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        class Endpoint < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Telnyx::Iam::IamAction::Endpoint, Telnyx::Internal::AnyHash)
            end

          # The HTTP method of the operation, or `null` when the route accepts every method.
          sig { returns(T.nilable(String)) }
          attr_accessor :http_method

          # The path of the operation, with its parameters in braces. A route that matches a
          # path prefix or a pattern shows the prefix or the pattern.
          sig { returns(String) }
          attr_accessor :path

          sig do
            params(http_method: T.nilable(String), path: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # The HTTP method of the operation, or `null` when the route accepts every method.
            http_method:,
            # The path of the operation, with its parameters in braces. A route that matches a
            # path prefix or a pattern shows the prefix or the pattern.
            path:
          )
          end

          sig do
            override.returns({ http_method: T.nilable(String), path: String })
          end
          def to_hash
          end
        end

        # Identifies the type of the resource.
        module RecordType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::Iam::IamAction::RecordType) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTION =
            T.let(:action, Telnyx::Iam::IamAction::RecordType::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Telnyx::Iam::IamAction::RecordType::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
