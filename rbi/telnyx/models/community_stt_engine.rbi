# typed: strong

module Telnyx
  module Models
    class CommunitySttEngine < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::CommunitySttEngine, Telnyx::Internal::AnyHash)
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

      sig { returns(String) }
      attr_accessor :organization_id

      # Whether the engine can serve traffic right now — independent of `visibility` and
      # `review_status`. `draft`: not yet approved (new and awaiting its first review,
      # rejected and awaiting a fix, or approved earlier and awaiting re-review after a
      # review-sensitive change). `active`: serving traffic. `disabled`: owner-paused,
      # reversible via `enable`. `suspended`: Telnyx-paused (an SLA or abuse action) —
      # the owner cannot clear this by calling `enable`; Telnyx can reinstate it.
      sig { returns(Telnyx::CommunitySttEngineStatus::TaggedSymbol) }
      attr_accessor :status

      sig { returns(String) }
      attr_accessor :user_id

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
      attr_reader :connect_timeout_ms

      sig { params(connect_timeout_ms: Integer).void }
      attr_writer :connect_timeout_ms

      sig { returns(T.nilable(String)) }
      attr_accessor :contact_email

      sig { returns(T.nilable(Time)) }
      attr_accessor :created_at

      sig { returns(T.nilable(String)) }
      attr_accessor :data_retention_policy_url

      # An `https://` page where callers learn how to get a key for your engine and how
      # to use it.
      sig { returns(T.nilable(String)) }
      attr_accessor :documentation_url

      sig { returns(T.nilable(String)) }
      attr_accessor :fallback_engine

      # An admin's note, set only alongside a `rejected` review decision.
      sig { returns(T.nilable(String)) }
      attr_accessor :review_notes

      # `pending`: submitted, awaiting an admin decision. `approved`: currently approved
      # for its last-submitted configuration. `rejected`: the last submission was
      # declined; see `review_notes`. `null`: never submitted, or a since-approved
      # engine had a review-sensitive field change and needs re-approval.
      sig do
        returns(
          T.nilable(Telnyx::CommunitySttEngine::ReviewStatus::TaggedSymbol)
        )
      end
      attr_accessor :review_status

      sig { returns(T.nilable(Time)) }
      attr_accessor :reviewed_at

      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :supported_encodings

      sig { returns(T.nilable(T::Array[Integer])) }
      attr_accessor :supported_sample_rates

      sig { returns(T.nilable(Time)) }
      attr_accessor :updated_at

      # The full record of a community STT engine you own. Select it by the engine's
      # `name` (not its `id`), with your own key for it (`api_key_ref`): on an
      # assistant, `model` is the name, or `<name>/<model>` for one of its `models`; on
      # Call Control, WebSocket streaming and TeXML, the name goes in the engine field
      # and the model in a separate field.
      sig do
        params(
          id: String,
          default_model: String,
          models: T::Array[Telnyx::CommunitySttEngineModel::OrHash],
          name: String,
          organization_id: String,
          status: Telnyx::CommunitySttEngineStatus::OrSymbol,
          user_id: String,
          visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol,
          websocket_url: String,
          connect_timeout_ms: Integer,
          contact_email: T.nilable(String),
          created_at: T.nilable(Time),
          data_retention_policy_url: T.nilable(String),
          documentation_url: T.nilable(String),
          fallback_engine: T.nilable(String),
          review_notes: T.nilable(String),
          review_status:
            T.nilable(Telnyx::CommunitySttEngine::ReviewStatus::OrSymbol),
          reviewed_at: T.nilable(Time),
          supported_encodings: T.nilable(T::Array[String]),
          supported_sample_rates: T.nilable(T::Array[Integer]),
          updated_at: T.nilable(Time)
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
        organization_id:,
        # Whether the engine can serve traffic right now — independent of `visibility` and
        # `review_status`. `draft`: not yet approved (new and awaiting its first review,
        # rejected and awaiting a fix, or approved earlier and awaiting re-review after a
        # review-sensitive change). `active`: serving traffic. `disabled`: owner-paused,
        # reversible via `enable`. `suspended`: Telnyx-paused (an SLA or abuse action) —
        # the owner cannot clear this by calling `enable`; Telnyx can reinstate it.
        status:,
        user_id:,
        # `private`: listed only for the owning organization, and usable only by it while
        # `status` is `draft` or `active`. `public`: once `status` is `active`, listed for
        # every organization via `GET /stt_integrations/discoverable` and usable by any
        # organization, by the engine's `name`. A public engine that is not `active`
        # (`draft`, `disabled` or `suspended`) is not usable by other organizations.
        visibility:,
        websocket_url:,
        connect_timeout_ms: nil,
        contact_email: nil,
        created_at: nil,
        data_retention_policy_url: nil,
        # An `https://` page where callers learn how to get a key for your engine and how
        # to use it.
        documentation_url: nil,
        fallback_engine: nil,
        # An admin's note, set only alongside a `rejected` review decision.
        review_notes: nil,
        # `pending`: submitted, awaiting an admin decision. `approved`: currently approved
        # for its last-submitted configuration. `rejected`: the last submission was
        # declined; see `review_notes`. `null`: never submitted, or a since-approved
        # engine had a review-sensitive field change and needs re-approval.
        review_status: nil,
        reviewed_at: nil,
        supported_encodings: nil,
        supported_sample_rates: nil,
        updated_at: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            default_model: String,
            models: T::Array[Telnyx::CommunitySttEngineModel],
            name: String,
            organization_id: String,
            status: Telnyx::CommunitySttEngineStatus::TaggedSymbol,
            user_id: String,
            visibility: Telnyx::CommunitySttEngineVisibility::TaggedSymbol,
            websocket_url: String,
            connect_timeout_ms: Integer,
            contact_email: T.nilable(String),
            created_at: T.nilable(Time),
            data_retention_policy_url: T.nilable(String),
            documentation_url: T.nilable(String),
            fallback_engine: T.nilable(String),
            review_notes: T.nilable(String),
            review_status:
              T.nilable(Telnyx::CommunitySttEngine::ReviewStatus::TaggedSymbol),
            reviewed_at: T.nilable(Time),
            supported_encodings: T.nilable(T::Array[String]),
            supported_sample_rates: T.nilable(T::Array[Integer]),
            updated_at: T.nilable(Time)
          }
        )
      end
      def to_hash
      end

      # `pending`: submitted, awaiting an admin decision. `approved`: currently approved
      # for its last-submitted configuration. `rejected`: the last submission was
      # declined; see `review_notes`. `null`: never submitted, or a since-approved
      # engine had a review-sensitive field change and needs re-approval.
      module ReviewStatus
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::CommunitySttEngine::ReviewStatus)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PENDING =
          T.let(
            :pending,
            Telnyx::CommunitySttEngine::ReviewStatus::TaggedSymbol
          )
        APPROVED =
          T.let(
            :approved,
            Telnyx::CommunitySttEngine::ReviewStatus::TaggedSymbol
          )
        REJECTED =
          T.let(
            :rejected,
            Telnyx::CommunitySttEngine::ReviewStatus::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::CommunitySttEngine::ReviewStatus::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
