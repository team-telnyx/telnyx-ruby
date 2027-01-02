# typed: strong

module Telnyx
  module Models
    IamV2APIKeyRules = Iam::IamV2APIKeyRules

    module Iam
      class IamV2APIKeyRules < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamV2APIKeyRules, Telnyx::Internal::AnyHash)
          end

        # Maximum lifetime in days from creation. Null clears the cap; omission preserves
        # it. Requires an explicit expires_at when enforced.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :max_lifetime_days

        # Require an explicit scope when using an API key, including on IAM-exempt
        # requests.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :require_scope

        sig { params(require_scope: T::Boolean).void }
        attr_writer :require_scope

        sig do
          params(
            max_lifetime_days: T.nilable(Integer),
            require_scope: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # Maximum lifetime in days from creation. Null clears the cap; omission preserves
          # it. Requires an explicit expires_at when enforced.
          max_lifetime_days: nil,
          # Require an explicit scope when using an API key, including on IAM-exempt
          # requests.
          require_scope: nil
        )
        end

        sig do
          override.returns(
            { max_lifetime_days: T.nilable(Integer), require_scope: T::Boolean }
          )
        end
        def to_hash
        end
      end
    end
  end
end
