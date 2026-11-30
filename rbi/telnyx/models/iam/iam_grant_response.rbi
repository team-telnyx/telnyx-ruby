# typed: strong

module Telnyx
  module Models
    IamGrantResponse = Iam::IamGrantResponse

    module Iam
      class IamGrantResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamGrantResponse, Telnyx::Internal::AnyHash)
          end

        sig { returns(Telnyx::Iam::IamGrant) }
        attr_reader :data

        sig { params(data: Telnyx::Iam::IamGrant::OrHash).void }
        attr_writer :data

        sig do
          params(data: Telnyx::Iam::IamGrant::OrHash).returns(T.attached_class)
        end
        def self.new(data:)
        end

        sig { override.returns({ data: Telnyx::Iam::IamGrant }) }
        def to_hash
        end
      end
    end
  end
end
