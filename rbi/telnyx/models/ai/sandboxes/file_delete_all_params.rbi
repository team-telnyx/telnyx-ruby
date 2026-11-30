# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class FileDeleteAllParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Sandboxes::FileDeleteAllParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :sandbox_id

          # Absolute path inside the sandbox, e.g. `/app/out.txt`, at most 4096 bytes in
          # UTF-8.
          sig { returns(String) }
          attr_accessor :path

          # Also delete a non-empty directory's contents.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :recursive

          sig { params(recursive: T::Boolean).void }
          attr_writer :recursive

          sig { returns(T.nilable(String)) }
          attr_reader :idempotency_key

          sig { params(idempotency_key: String).void }
          attr_writer :idempotency_key

          sig do
            params(
              sandbox_id: String,
              path: String,
              recursive: T::Boolean,
              idempotency_key: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            sandbox_id:,
            # Absolute path inside the sandbox, e.g. `/app/out.txt`, at most 4096 bytes in
            # UTF-8.
            path:,
            # Also delete a non-empty directory's contents.
            recursive: nil,
            idempotency_key: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                sandbox_id: String,
                path: String,
                recursive: T::Boolean,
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
