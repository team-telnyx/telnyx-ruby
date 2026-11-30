# typed: strong

module Telnyx
  module Models
    module Iam
      module APIKeys
        class IamAPIKeyScopeResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::Iam::APIKeys::IamAPIKeyScope) }
          attr_reader :data

          sig do
            params(data: Telnyx::Iam::APIKeys::IamAPIKeyScope::OrHash).void
          end
          attr_writer :data

          sig do
            params(data: Telnyx::Iam::APIKeys::IamAPIKeyScope::OrHash).returns(
              T.attached_class
            )
          end
          def self.new(data:)
          end

          sig do
            override.returns({ data: Telnyx::Iam::APIKeys::IamAPIKeyScope })
          end
          def to_hash
          end
        end
      end
    end
  end
end
