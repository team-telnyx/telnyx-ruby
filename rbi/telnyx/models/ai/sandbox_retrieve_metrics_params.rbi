# typed: strong

module Telnyx
  module Models
    module AI
      class SandboxRetrieveMetricsParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AI::SandboxRetrieveMetricsParams,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :sandbox_id

        # Start of the range (RFC 3339, with a UTC offset). Default: 60 minutes before
        # `to`, clipped to the sandbox's lifetime.
        sig { returns(T.nilable(Time)) }
        attr_reader :from

        sig { params(from: Time).void }
        attr_writer :from

        # End of the range (RFC 3339, with a UTC offset). Default: now, or the sandbox's
        # end if it has ended.
        sig { returns(T.nilable(Time)) }
        attr_reader :to

        sig { params(to: Time).void }
        attr_writer :to

        sig do
          params(
            sandbox_id: String,
            from: Time,
            to: Time,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          sandbox_id:,
          # Start of the range (RFC 3339, with a UTC offset). Default: 60 minutes before
          # `to`, clipped to the sandbox's lifetime.
          from: nil,
          # End of the range (RFC 3339, with a UTC offset). Default: now, or the sandbox's
          # end if it has ended.
          to: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              sandbox_id: String,
              from: Time,
              to: Time,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
