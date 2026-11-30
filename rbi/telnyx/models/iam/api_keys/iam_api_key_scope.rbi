# typed: strong

module Telnyx
  module Models
    module Iam
      module APIKeys
        class IamAPIKeyScope < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::APIKeys::IamAPIKeyScope,
                Telnyx::Internal::AnyHash
              )
            end

          # The scope statement's ID.
          sig { returns(String) }
          attr_accessor :id

          # Action IDs, wildcards such as `number_order.*`, or `*`.
          sig { returns(T::Array[String]) }
          attr_accessor :actions

          # The API key the statement narrows.
          sig { returns(String) }
          attr_accessor :api_key_id

          # When the statement was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # Whether the statement allows or denies its actions to the key.
          sig do
            returns(Telnyx::Iam::APIKeys::IamAPIKeyScope::Effect::TaggedSymbol)
          end
          attr_accessor :effect

          # Identifies the type of the resource.
          sig do
            returns(
              Telnyx::Iam::APIKeys::IamAPIKeyScope::RecordType::TaggedSymbol
            )
          end
          attr_accessor :record_type

          # When the statement was last changed.
          sig { returns(Time) }
          attr_accessor :updated_at

          sig do
            params(
              id: String,
              actions: T::Array[String],
              api_key_id: String,
              created_at: Time,
              effect: Telnyx::Iam::APIKeys::IamAPIKeyScope::Effect::OrSymbol,
              record_type:
                Telnyx::Iam::APIKeys::IamAPIKeyScope::RecordType::OrSymbol,
              updated_at: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # The scope statement's ID.
            id:,
            # Action IDs, wildcards such as `number_order.*`, or `*`.
            actions:,
            # The API key the statement narrows.
            api_key_id:,
            # When the statement was created.
            created_at:,
            # Whether the statement allows or denies its actions to the key.
            effect:,
            # Identifies the type of the resource.
            record_type:,
            # When the statement was last changed.
            updated_at:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                actions: T::Array[String],
                api_key_id: String,
                created_at: Time,
                effect:
                  Telnyx::Iam::APIKeys::IamAPIKeyScope::Effect::TaggedSymbol,
                record_type:
                  Telnyx::Iam::APIKeys::IamAPIKeyScope::RecordType::TaggedSymbol,
                updated_at: Time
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
                T.all(Symbol, Telnyx::Iam::APIKeys::IamAPIKeyScope::Effect)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Telnyx::Iam::APIKeys::IamAPIKeyScope::Effect::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Telnyx::Iam::APIKeys::IamAPIKeyScope::Effect::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::APIKeys::IamAPIKeyScope::Effect::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Identifies the type of the resource.
          module RecordType
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Telnyx::Iam::APIKeys::IamAPIKeyScope::RecordType)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            API_KEY_SCOPE =
              T.let(
                :api_key_scope,
                Telnyx::Iam::APIKeys::IamAPIKeyScope::RecordType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::APIKeys::IamAPIKeyScope::RecordType::TaggedSymbol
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
