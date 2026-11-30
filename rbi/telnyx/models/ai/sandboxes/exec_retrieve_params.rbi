# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class ExecRetrieveParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Sandboxes::ExecRetrieveParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :sandbox_id

          sig { returns(String) }
          attr_accessor :exec_id

          # Seconds to wait for the exec to end. `0` (default) returns at once; the server
          # waits at most 10 s and clamps larger values.
          sig { returns(T.nilable(Integer)) }
          attr_reader :wait

          sig { params(wait: Integer).void }
          attr_writer :wait

          sig do
            params(
              sandbox_id: String,
              exec_id: String,
              wait: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            sandbox_id:,
            exec_id:,
            # Seconds to wait for the exec to end. `0` (default) returns at once; the server
            # waits at most 10 s and clamps larger values.
            wait: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                sandbox_id: String,
                exec_id: String,
                wait: Integer,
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
end
