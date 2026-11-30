# typed: strong

module Telnyx
  module Models
    class SttIntegrationRetrieveDiscoverableResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig do
        returns(
          T::Array[
            Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse::Data
          ]
        )
      end
      attr_accessor :data

      sig { returns(Telnyx::CommunitySttEngineListMeta) }
      attr_reader :meta

      sig { params(meta: Telnyx::CommunitySttEngineListMeta::OrHash).void }
      attr_writer :meta

      sig do
        params(
          data:
            T::Array[
              Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse::Data::OrHash
            ],
          meta: Telnyx::CommunitySttEngineListMeta::OrHash
        ).returns(T.attached_class)
      end
      def self.new(data:, meta:)
      end

      sig do
        override.returns(
          {
            data:
              T::Array[
                Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse::Data
              ],
            meta: Telnyx::CommunitySttEngineListMeta
          }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        # The model used when a call names none: the `name` of one of `models`. Always
        # present; with a single model, it is that model.
        sig { returns(String) }
        attr_accessor :default_model

        # The models your engine offers, each with the languages it supports. A caller
        # selects one by sending its `name` as `model` next to the engine's name; your
        # engine receives it as the `model` connect parameter. At least one, up to 20;
        # each `name` is 1-32 characters: lowercase letters, digits, hyphens, underscores
        # and dots, starting with a letter or digit. A model's `supported_languages` is
        # its own list: a model that lists none accepts any language. Models and their
        # languages are reviewed with the engine: changing them requires re-approval.
        # Sending `models` replaces the whole list.
        sig { returns(T::Array[Telnyx::CommunitySttEngineModel]) }
        attr_accessor :models

        # The engine's unique name. Send it as the engine (for example the start of
        # `model` on an assistant).
        sig { returns(String) }
        attr_accessor :name

        # Whether the engine can serve traffic right now — independent of `visibility` and
        # `review_status`. `draft`: not yet approved (new and awaiting its first review,
        # rejected and awaiting a fix, or approved earlier and awaiting re-review after a
        # review-sensitive change). `active`: serving traffic. `disabled`: owner-paused,
        # reversible via `enable`. `suspended`: Telnyx-paused (an SLA or abuse action) —
        # the owner cannot clear this by calling `enable`; Telnyx can reinstate it.
        sig { returns(Telnyx::CommunitySttEngineStatus::TaggedSymbol) }
        attr_accessor :status

        # `private`: listed only for the owning organization, and usable only by it while
        # `status` is `draft` or `active`. `public`: once `status` is `active`, listed for
        # every organization via `GET /stt_integrations/discoverable` and usable by any
        # organization, by the engine's `name`. A public engine that is not `active`
        # (`draft`, `disabled` or `suspended`) is not usable by other organizations.
        sig { returns(Telnyx::CommunitySttEngineVisibility::TaggedSymbol) }
        attr_accessor :visibility

        sig { returns(String) }
        attr_accessor :websocket_url

        sig { returns(T.nilable(Integer)) }
        attr_accessor :connect_timeout_ms

        sig { returns(T.nilable(Time)) }
        attr_accessor :created_at

        sig { returns(T.nilable(String)) }
        attr_accessor :data_retention_policy_url

        # Where to learn how to get a key for this engine and how to use it.
        sig { returns(T.nilable(String)) }
        attr_accessor :documentation_url

        sig { returns(T.nilable(T::Array[String])) }
        attr_accessor :supported_encodings

        sig { returns(T.nilable(T::Array[Integer])) }
        attr_accessor :supported_sample_rates

        # A redacted projection of a community STT engine, safe to show across
        # organizations — excludes owner identifiers, `contact_email`, and review-workflow
        # fields.
        sig do
          params(
            id: String,
            default_model: String,
            models: T::Array[Telnyx::CommunitySttEngineModel::OrHash],
            name: String,
            status: Telnyx::CommunitySttEngineStatus::OrSymbol,
            visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol,
            websocket_url: String,
            connect_timeout_ms: T.nilable(Integer),
            created_at: T.nilable(Time),
            data_retention_policy_url: T.nilable(String),
            documentation_url: T.nilable(String),
            supported_encodings: T.nilable(T::Array[String]),
            supported_sample_rates: T.nilable(T::Array[Integer])
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # The model used when a call names none: the `name` of one of `models`. Always
          # present; with a single model, it is that model.
          default_model:,
          # The models your engine offers, each with the languages it supports. A caller
          # selects one by sending its `name` as `model` next to the engine's name; your
          # engine receives it as the `model` connect parameter. At least one, up to 20;
          # each `name` is 1-32 characters: lowercase letters, digits, hyphens, underscores
          # and dots, starting with a letter or digit. A model's `supported_languages` is
          # its own list: a model that lists none accepts any language. Models and their
          # languages are reviewed with the engine: changing them requires re-approval.
          # Sending `models` replaces the whole list.
          models:,
          # The engine's unique name. Send it as the engine (for example the start of
          # `model` on an assistant).
          name:,
          # Whether the engine can serve traffic right now — independent of `visibility` and
          # `review_status`. `draft`: not yet approved (new and awaiting its first review,
          # rejected and awaiting a fix, or approved earlier and awaiting re-review after a
          # review-sensitive change). `active`: serving traffic. `disabled`: owner-paused,
          # reversible via `enable`. `suspended`: Telnyx-paused (an SLA or abuse action) —
          # the owner cannot clear this by calling `enable`; Telnyx can reinstate it.
          status:,
          # `private`: listed only for the owning organization, and usable only by it while
          # `status` is `draft` or `active`. `public`: once `status` is `active`, listed for
          # every organization via `GET /stt_integrations/discoverable` and usable by any
          # organization, by the engine's `name`. A public engine that is not `active`
          # (`draft`, `disabled` or `suspended`) is not usable by other organizations.
          visibility:,
          websocket_url:,
          connect_timeout_ms: nil,
          created_at: nil,
          data_retention_policy_url: nil,
          # Where to learn how to get a key for this engine and how to use it.
          documentation_url: nil,
          supported_encodings: nil,
          supported_sample_rates: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              default_model: String,
              models: T::Array[Telnyx::CommunitySttEngineModel],
              name: String,
              status: Telnyx::CommunitySttEngineStatus::TaggedSymbol,
              visibility: Telnyx::CommunitySttEngineVisibility::TaggedSymbol,
              websocket_url: String,
              connect_timeout_ms: T.nilable(Integer),
              created_at: T.nilable(Time),
              data_retention_policy_url: T.nilable(String),
              documentation_url: T.nilable(String),
              supported_encodings: T.nilable(T::Array[String]),
              supported_sample_rates: T.nilable(T::Array[Integer])
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
