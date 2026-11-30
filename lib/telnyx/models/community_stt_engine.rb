# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::SttIntegrations#create
    class CommunitySttEngine < Telnyx::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute default_model
      #   The model used when a call names none: the `name` of one of `models`. Always
      #   present; with a single model, it is that model.
      #
      #   @return [String]
      required :default_model, String

      # @!attribute models
      #   The models your engine offers, each with the languages it supports. A caller
      #   selects one by sending its `name` as `model` next to the engine's name; your
      #   engine receives it as the `model` connect parameter. At least one, up to 20;
      #   each `name` is 1-32 characters: lowercase letters, digits, hyphens, underscores
      #   and dots, starting with a letter or digit. A model's `supported_languages` is
      #   its own list: a model that lists none accepts any language. Models and their
      #   languages are reviewed with the engine: changing them requires re-approval.
      #   Sending `models` replaces the whole list.
      #
      #   @return [Array<Telnyx::Models::CommunitySttEngineModel>]
      required :models, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngineModel] }

      # @!attribute name
      #   The engine's unique name. Send it as the engine (for example the start of
      #   `model` on an assistant).
      #
      #   @return [String]
      required :name, String

      # @!attribute organization_id
      #
      #   @return [String]
      required :organization_id, String

      # @!attribute status
      #   Whether the engine can serve traffic right now — independent of `visibility` and
      #   `review_status`. `draft`: not yet approved (new and awaiting its first review,
      #   rejected and awaiting a fix, or approved earlier and awaiting re-review after a
      #   review-sensitive change). `active`: serving traffic. `disabled`: owner-paused,
      #   reversible via `enable`. `suspended`: Telnyx-paused (an SLA or abuse action) —
      #   the owner cannot clear this by calling `enable`; Telnyx can reinstate it.
      #
      #   @return [Symbol, Telnyx::Models::CommunitySttEngineStatus]
      required :status, enum: -> { Telnyx::CommunitySttEngineStatus }

      # @!attribute user_id
      #
      #   @return [String]
      required :user_id, String

      # @!attribute visibility
      #   `private`: listed only for the owning organization, and usable only by it while
      #   `status` is `draft` or `active`. `public`: once `status` is `active`, listed for
      #   every organization via `GET /stt_integrations/discoverable` and usable by any
      #   organization, by the engine's `name`. A public engine that is not `active`
      #   (`draft`, `disabled` or `suspended`) is not usable by other organizations.
      #
      #   @return [Symbol, Telnyx::Models::CommunitySttEngineVisibility]
      required :visibility, enum: -> { Telnyx::CommunitySttEngineVisibility }

      # @!attribute websocket_url
      #
      #   @return [String]
      required :websocket_url, String

      # @!attribute connect_timeout_ms
      #
      #   @return [Integer, nil]
      optional :connect_timeout_ms, Integer

      # @!attribute contact_email
      #
      #   @return [String, nil]
      optional :contact_email, String, nil?: true

      # @!attribute created_at
      #
      #   @return [Time, nil]
      optional :created_at, Time, nil?: true

      # @!attribute data_retention_policy_url
      #
      #   @return [String, nil]
      optional :data_retention_policy_url, String, nil?: true

      # @!attribute documentation_url
      #   An `https://` page where callers learn how to get a key for your engine and how
      #   to use it.
      #
      #   @return [String, nil]
      optional :documentation_url, String, nil?: true

      # @!attribute fallback_engine
      #
      #   @return [String, nil]
      optional :fallback_engine, String, nil?: true

      # @!attribute review_notes
      #   An admin's note, set only alongside a `rejected` review decision.
      #
      #   @return [String, nil]
      optional :review_notes, String, nil?: true

      # @!attribute review_status
      #   `pending`: submitted, awaiting an admin decision. `approved`: currently approved
      #   for its last-submitted configuration. `rejected`: the last submission was
      #   declined; see `review_notes`. `null`: never submitted, or a since-approved
      #   engine had a review-sensitive field change and needs re-approval.
      #
      #   @return [Symbol, Telnyx::Models::CommunitySttEngine::ReviewStatus, nil]
      optional :review_status, enum: -> { Telnyx::CommunitySttEngine::ReviewStatus }, nil?: true

      # @!attribute reviewed_at
      #
      #   @return [Time, nil]
      optional :reviewed_at, Time, nil?: true

      # @!attribute supported_encodings
      #
      #   @return [Array<String>, nil]
      optional :supported_encodings, Telnyx::Internal::Type::ArrayOf[String], nil?: true

      # @!attribute supported_sample_rates
      #
      #   @return [Array<Integer>, nil]
      optional :supported_sample_rates, Telnyx::Internal::Type::ArrayOf[Integer], nil?: true

      # @!attribute updated_at
      #
      #   @return [Time, nil]
      optional :updated_at, Time, nil?: true

      # @!method initialize(id:, default_model:, models:, name:, organization_id:, status:, user_id:, visibility:, websocket_url:, connect_timeout_ms: nil, contact_email: nil, created_at: nil, data_retention_policy_url: nil, documentation_url: nil, fallback_engine: nil, review_notes: nil, review_status: nil, reviewed_at: nil, supported_encodings: nil, supported_sample_rates: nil, updated_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::CommunitySttEngine} for more details.
      #
      #   The full record of a community STT engine you own. Select it by the engine's
      #   `name` (not its `id`), with your own key for it (`api_key_ref`): on an
      #   assistant, `model` is the name, or `<name>/<model>` for one of its `models`; on
      #   Call Control, WebSocket streaming and TeXML, the name goes in the engine field
      #   and the model in a separate field.
      #
      #   @param id [String]
      #
      #   @param default_model [String] The model used when a call names none: the `name` of one of `models`. Always pre
      #
      #   @param models [Array<Telnyx::Models::CommunitySttEngineModel>] The models your engine offers, each with the languages it supports. A caller sel
      #
      #   @param name [String] The engine's unique name. Send it as the engine (for example the start of `model
      #
      #   @param organization_id [String]
      #
      #   @param status [Symbol, Telnyx::Models::CommunitySttEngineStatus] Whether the engine can serve traffic right now — independent of `visibility` and
      #
      #   @param user_id [String]
      #
      #   @param visibility [Symbol, Telnyx::Models::CommunitySttEngineVisibility] `private`: listed only for the owning organization, and usable only by it while
      #
      #   @param websocket_url [String]
      #
      #   @param connect_timeout_ms [Integer]
      #
      #   @param contact_email [String, nil]
      #
      #   @param created_at [Time, nil]
      #
      #   @param data_retention_policy_url [String, nil]
      #
      #   @param documentation_url [String, nil] An `https://` page where callers learn how to get a key for your engine and how
      #
      #   @param fallback_engine [String, nil]
      #
      #   @param review_notes [String, nil] An admin's note, set only alongside a `rejected` review decision.
      #
      #   @param review_status [Symbol, Telnyx::Models::CommunitySttEngine::ReviewStatus, nil] `pending`: submitted, awaiting an admin decision. `approved`: currently approved
      #
      #   @param reviewed_at [Time, nil]
      #
      #   @param supported_encodings [Array<String>, nil]
      #
      #   @param supported_sample_rates [Array<Integer>, nil]
      #
      #   @param updated_at [Time, nil]

      # `pending`: submitted, awaiting an admin decision. `approved`: currently approved
      # for its last-submitted configuration. `rejected`: the last submission was
      # declined; see `review_notes`. `null`: never submitted, or a since-approved
      # engine had a review-sensitive field change and needs re-approval.
      #
      # @see Telnyx::Models::CommunitySttEngine#review_status
      module ReviewStatus
        extend Telnyx::Internal::Type::Enum

        PENDING = :pending
        APPROVED = :approved
        REJECTED = :rejected

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
