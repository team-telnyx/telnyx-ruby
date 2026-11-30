# typed: strong

module Telnyx
  module Models
    module Iam
      class ActionRetrieveResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::Iam::ActionRetrieveResponse,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(Telnyx::Iam::IamAction) }
        attr_reader :data

        sig { params(data: Telnyx::Iam::IamAction::OrHash).void }
        attr_writer :data

        sig do
          params(data: Telnyx::Iam::IamAction::OrHash).returns(T.attached_class)
        end
        def self.new(data:)
        end

        sig { override.returns({ data: Telnyx::Iam::IamAction }) }
        def to_hash
        end
      end
    end
  end
end
