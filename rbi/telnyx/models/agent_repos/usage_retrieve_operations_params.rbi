# typed: strong

module Telnyx
  module Models
    module AgentRepos
      class UsageRetrieveOperationsParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AgentRepos::UsageRetrieveOperationsParams,
              Telnyx::Internal::AnyHash
            )
          end

        # The start of the range, an RFC 3339 time. Defaults to the first day of the
        # current month at 00:00 UTC.
        sig { returns(T.nilable(Time)) }
        attr_reader :from

        sig { params(from: Time).void }
        attr_writer :from

        # The end of the range, an RFC 3339 time. Defaults to now.
        sig { returns(T.nilable(Time)) }
        attr_reader :to

        sig { params(to: Time).void }
        attr_writer :to

        sig do
          params(
            from: Time,
            to: Time,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The start of the range, an RFC 3339 time. Defaults to the first day of the
          # current month at 00:00 UTC.
          from: nil,
          # The end of the range, an RFC 3339 time. Defaults to now.
          to: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            { from: Time, to: Time, request_options: Telnyx::RequestOptions }
          )
        end
        def to_hash
        end
      end
    end
  end
end
