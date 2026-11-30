# typed: strong

module Telnyx
  module Models
    module AI
      class SandboxRetrieveWaitParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AI::SandboxRetrieveWaitParams,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :sandbox_id

        # Seconds to wait. The server waits at most 10 s; larger values are clamped. `0`
        # returns at once.
        sig { returns(T.nilable(Integer)) }
        attr_reader :timeout

        sig { params(timeout: Integer).void }
        attr_writer :timeout

        sig do
          params(
            sandbox_id: String,
            timeout: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          sandbox_id:,
          # Seconds to wait. The server waits at most 10 s; larger values are clamped. `0`
          # returns at once.
          timeout: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              sandbox_id: String,
              timeout: Integer,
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
