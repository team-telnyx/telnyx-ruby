# typed: strong

module Telnyx
  module Models
    IamAPIKeyResponse = Iam::IamAPIKeyResponse

    module Iam
      class IamAPIKeyResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamAPIKeyResponse, Telnyx::Internal::AnyHash)
          end

        sig { returns(Telnyx::Iam::IamAPIKey) }
        attr_reader :data

        sig { params(data: Telnyx::Iam::IamAPIKey::OrHash).void }
        attr_writer :data

        sig do
          params(data: Telnyx::Iam::IamAPIKey::OrHash).returns(T.attached_class)
        end
        def self.new(data:)
        end

        sig { override.returns({ data: Telnyx::Iam::IamAPIKey }) }
        def to_hash
        end
      end
    end
  end
end
