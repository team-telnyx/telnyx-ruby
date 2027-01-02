# typed: strong

module Telnyx
  module Models
    IamServiceAccountTokenRules = Iam::IamServiceAccountTokenRules

    module Iam
      class IamServiceAccountTokenRules < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Iam::IamServiceAccountTokenRules,
              Telnyx::Internal::AnyHash
            )
          end

        # Maximum lifetime in days from creation. Null clears the cap; omission preserves
        # it. Requires an explicit expires_at when enforced.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :max_lifetime_days

        sig do
          params(max_lifetime_days: T.nilable(Integer)).returns(
            T.attached_class
          )
        end
        def self.new(
          # Maximum lifetime in days from creation. Null clears the cap; omission preserves
          # it. Requires an explicit expires_at when enforced.
          max_lifetime_days: nil
        )
        end

        sig { override.returns({ max_lifetime_days: T.nilable(Integer) }) }
        def to_hash
        end
      end
    end
  end
end
