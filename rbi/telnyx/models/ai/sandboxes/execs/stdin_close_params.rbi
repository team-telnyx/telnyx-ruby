# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        module Execs
          class StdinCloseParams < Telnyx::Internal::Type::BaseModel
            extend Telnyx::Internal::Type::RequestParameters::Converter
            include Telnyx::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::Sandboxes::Execs::StdinCloseParams,
                  Telnyx::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :sandbox_id

            sig { returns(String) }
            attr_accessor :exec_id

            sig { returns(T.nilable(String)) }
            attr_reader :idempotency_key

            sig { params(idempotency_key: String).void }
            attr_writer :idempotency_key

            sig do
              params(
                sandbox_id: String,
                exec_id: String,
                idempotency_key: String,
                request_options: Telnyx::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              sandbox_id:,
              exec_id:,
              idempotency_key: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  sandbox_id: String,
                  exec_id: String,
                  idempotency_key: String,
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
end
