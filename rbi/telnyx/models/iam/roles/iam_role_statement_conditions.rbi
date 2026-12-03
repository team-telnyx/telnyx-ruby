# typed: strong

module Telnyx
  module Models
    module Iam
      module Roles
        class IamRoleStatementConditions < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Roles::IamRoleStatementConditions,
                Telnyx::Internal::AnyHash
              )
            end

          # IPv4 or IPv6 addresses or CIDR ranges, such as `203.0.113.0/24`. The statement
          # applies only to requests from one of them. A bare address is a single host.
          # `null` means no IP condition.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :ip

          # Conditions a request must meet for the statement to apply to it.
          sig do
            params(ip: T.nilable(T::Array[String])).returns(T.attached_class)
          end
          def self.new(
            # IPv4 or IPv6 addresses or CIDR ranges, such as `203.0.113.0/24`. The statement
            # applies only to requests from one of them. A bare address is a single host.
            # `null` means no IP condition.
            ip: nil
          )
          end

          sig { override.returns({ ip: T.nilable(T::Array[String]) }) }
          def to_hash
          end
        end
      end
    end
  end
end
