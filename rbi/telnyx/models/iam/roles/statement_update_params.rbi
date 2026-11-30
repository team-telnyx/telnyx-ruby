# typed: strong

module Telnyx
  module Models
    module Iam
      module Roles
        class StatementUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Roles::StatementUpdateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :role_id

          sig { returns(String) }
          attr_accessor :statement_id

          # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
          # which covers every action ID that starts with `number_order.`, or `*`, which
          # covers every action. Every entry must match the catalog. Duplicates are removed.
          sig { returns(T::Array[String]) }
          attr_accessor :actions

          # Whether the statement allows or denies its actions.
          sig do
            returns(Telnyx::Iam::Roles::StatementUpdateParams::Effect::OrSymbol)
          end
          attr_accessor :effect

          sig do
            params(
              role_id: String,
              statement_id: String,
              actions: T::Array[String],
              effect:
                Telnyx::Iam::Roles::StatementUpdateParams::Effect::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            role_id:,
            statement_id:,
            # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
            # which covers every action ID that starts with `number_order.`, or `*`, which
            # covers every action. Every entry must match the catalog. Duplicates are removed.
            actions:,
            # Whether the statement allows or denies its actions.
            effect:,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                role_id: String,
                statement_id: String,
                actions: T::Array[String],
                effect:
                  Telnyx::Iam::Roles::StatementUpdateParams::Effect::OrSymbol,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Whether the statement allows or denies its actions.
          module Effect
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Telnyx::Iam::Roles::StatementUpdateParams::Effect)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Telnyx::Iam::Roles::StatementUpdateParams::Effect::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Telnyx::Iam::Roles::StatementUpdateParams::Effect::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::Roles::StatementUpdateParams::Effect::TaggedSymbol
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
