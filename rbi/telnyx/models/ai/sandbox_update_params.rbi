# typed: strong

module Telnyx
  module Models
    module AI
      class SandboxUpdateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::SandboxUpdateParams, Telnyx::Internal::AnyHash)
          end

        sig { returns(String) }
        attr_accessor :sandbox_id

        # Replaces the whole tag set; `{}` clears it. Your own key/value labels, e.g.
        # `{"project": "llm-ft"}`. At most 20 tags; keys 1–63 characters, values up
        # to 255. Filter on them with `GET /ai/sandboxes?tag[<key>]=<value>`.
        sig { returns(T::Hash[Symbol, String]) }
        attr_accessor :tags

        sig { returns(T.nilable(String)) }
        attr_reader :idempotency_key

        sig { params(idempotency_key: String).void }
        attr_writer :idempotency_key

        sig do
          params(
            sandbox_id: String,
            tags: T::Hash[Symbol, String],
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          sandbox_id:,
          # Replaces the whole tag set; `{}` clears it. Your own key/value labels, e.g.
          # `{"project": "llm-ft"}`. At most 20 tags; keys 1–63 characters, values up
          # to 255. Filter on them with `GET /ai/sandboxes?tag[<key>]=<value>`.
          tags:,
          idempotency_key: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              sandbox_id: String,
              tags: T::Hash[Symbol, String],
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
