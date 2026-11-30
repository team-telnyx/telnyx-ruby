# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::SttIntegrations#retrieve_discoverable
    class SttIntegrationRetrieveDiscoverableResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse::Data>]
      required :data,
               -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse::Data] }

      # @!attribute meta
      #
      #   @return [Telnyx::Models::CommunitySttEngineListMeta]
      required :meta, -> { Telnyx::CommunitySttEngineListMeta }

      # @!method initialize(data:, meta:)
      #   @param data [Array<Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse::Data>]
      #   @param meta [Telnyx::Models::CommunitySttEngineListMeta]

      class Data < Telnyx::Internal::Type::BaseModel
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
        optional :connect_timeout_ms, Integer, nil?: true

        # @!attribute created_at
        #
        #   @return [Time, nil]
        optional :created_at, Time, nil?: true

        # @!attribute data_retention_policy_url
        #
        #   @return [String, nil]
        optional :data_retention_policy_url, String, nil?: true

        # @!attribute documentation_url
        #   Where to learn how to get a key for this engine and how to use it.
        #
        #   @return [String, nil]
        optional :documentation_url, String, nil?: true

        # @!attribute supported_encodings
        #
        #   @return [Array<String>, nil]
        optional :supported_encodings, Telnyx::Internal::Type::ArrayOf[String], nil?: true

        # @!attribute supported_sample_rates
        #
        #   @return [Array<Integer>, nil]
        optional :supported_sample_rates, Telnyx::Internal::Type::ArrayOf[Integer], nil?: true

        # @!method initialize(id:, default_model:, models:, name:, status:, visibility:, websocket_url:, connect_timeout_ms: nil, created_at: nil, data_retention_policy_url: nil, documentation_url: nil, supported_encodings: nil, supported_sample_rates: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse::Data} for more
        #   details.
        #
        #   A redacted projection of a community STT engine, safe to show across
        #   organizations — excludes owner identifiers, `contact_email`, and review-workflow
        #   fields.
        #
        #   @param id [String]
        #
        #   @param default_model [String] The model used when a call names none: the `name` of one of `models`. Always pre
        #
        #   @param models [Array<Telnyx::Models::CommunitySttEngineModel>] The models your engine offers, each with the languages it supports. A caller sel
        #
        #   @param name [String] The engine's unique name. Send it as the engine (for example the start of `model
        #
        #   @param status [Symbol, Telnyx::Models::CommunitySttEngineStatus] Whether the engine can serve traffic right now — independent of `visibility` and
        #
        #   @param visibility [Symbol, Telnyx::Models::CommunitySttEngineVisibility] `private`: listed only for the owning organization, and usable only by it while
        #
        #   @param websocket_url [String]
        #
        #   @param connect_timeout_ms [Integer, nil]
        #
        #   @param created_at [Time, nil]
        #
        #   @param data_retention_policy_url [String, nil]
        #
        #   @param documentation_url [String, nil] Where to learn how to get a key for this engine and how to use it.
        #
        #   @param supported_encodings [Array<String>, nil]
        #
        #   @param supported_sample_rates [Array<Integer>, nil]
      end
    end
  end
end
