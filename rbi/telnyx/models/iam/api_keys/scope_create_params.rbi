# typed: strong

module Telnyx
  module Models
    module Iam
      module APIKeys
        class ScopeCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::APIKeys::ScopeCreateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
          # which covers every action ID that starts with `number_order.`, or `*`, which
          # covers every action. Every entry must match the catalog. Duplicates are removed.
          sig { returns(T::Array[String]) }
          attr_accessor :actions

          # Whether the statement allows or denies its actions to the key.
          sig do
            returns(
              T.nilable(
                Telnyx::Iam::APIKeys::ScopeCreateParams::Effect::OrSymbol
              )
            )
          end
          attr_reader :effect

          sig do
            params(
              effect: Telnyx::Iam::APIKeys::ScopeCreateParams::Effect::OrSymbol
            ).void
          end
          attr_writer :effect

          sig do
            params(
              id: String,
              actions: T::Array[String],
              effect: Telnyx::Iam::APIKeys::ScopeCreateParams::Effect::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            id:,
            # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
            # which covers every action ID that starts with `number_order.`, or `*`, which
            # covers every action. Every entry must match the catalog. Duplicates are removed.
            actions:,
            # Whether the statement allows or denies its actions to the key.
            effect: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                id: String,
                actions: T::Array[String],
                effect:
                  Telnyx::Iam::APIKeys::ScopeCreateParams::Effect::OrSymbol,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Whether the statement allows or denies its actions to the key.
          module Effect
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Telnyx::Iam::APIKeys::ScopeCreateParams::Effect)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Telnyx::Iam::APIKeys::ScopeCreateParams::Effect::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Telnyx::Iam::APIKeys::ScopeCreateParams::Effect::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::APIKeys::ScopeCreateParams::Effect::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
