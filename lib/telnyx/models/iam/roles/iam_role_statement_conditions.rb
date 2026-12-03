# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Roles
        class IamRoleStatementConditions < Telnyx::Internal::Type::BaseModel
          # @!attribute ip
          #   IPv4 or IPv6 addresses or CIDR ranges, such as `203.0.113.0/24`. The statement
          #   applies only to requests from one of them. A bare address is a single host.
          #   `null` means no IP condition.
          #
          #   @return [Array<String>, nil]
          optional :ip, Telnyx::Internal::Type::ArrayOf[String], nil?: true

          # @!method initialize(ip: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::Roles::IamRoleStatementConditions} for more details.
          #
          #   Conditions a request must meet for the statement to apply to it.
          #
          #   @param ip [Array<String>, nil] IPv4 or IPv6 addresses or CIDR ranges, such as `203.0.113.0/24`. The statement a
        end
      end
    end
  end
end
