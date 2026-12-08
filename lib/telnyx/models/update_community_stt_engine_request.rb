# frozen_string_literal: true

module Telnyx
  module Models
    class UpdateCommunitySttEngineRequest < Telnyx::Internal::Type::BaseModel
      # @!attribute connect_timeout_ms
      #
      #   @return [Integer, nil]
      optional :connect_timeout_ms, Integer

      # @!attribute contact_email
      #   Send `null` to clear it; omit the field to leave it unchanged.
      #
      #   @return [String, nil]
      optional :contact_email, String, nil?: true

      # @!attribute data_retention_policy_url
      #   Send `null` to clear it; omit the field to leave it unchanged.
      #
      #   @return [String, nil]
      optional :data_retention_policy_url, String, nil?: true

      # @!attribute default_model
      #   The model used when a call names none. Must be the `name` of one of `models`.
      #   Required when the engine has more than one model; with a single model it is that
      #   model and may be omitted.
      #
      #   @return [String, nil]
      optional :default_model, String

      # @!attribute documentation_url
      #   An `https://` page where callers learn how to get a key for your engine and how
      #   to use it, with a host and no credentials in it, at most 2048 characters. Send
      #   `null` to clear it; omit the field to leave it unchanged.
      #
      #   @return [String, nil]
      optional :documentation_url, String, nil?: true

      # @!attribute fallback_engine
      #   Send `null` to clear it; omit the field to leave it unchanged.
      #
      #   @return [String, nil]
      optional :fallback_engine, String, nil?: true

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
      #   @return [Array<Telnyx::Models::CommunitySttEngineModel>, nil]
      optional :models, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngineModel] }

      # @!attribute name
      #   The engine's unique name, and how you select it: send it as the engine (the
      #   start of `model` on an assistant, `<name>` or `<name>/<model>`;
      #   `transcription_engine` on Call Control and WebSocket streaming;
      #   `transcriptionEngine` in TeXML) together with your own key (`api_key_ref`). 1-64
      #   characters: lowercase letters, digits, hyphens and underscores, starting with a
      #   letter or digit. Vendor names (`deepgram`, `azure`, `telnyx`, `google`, `xai`,
      #   `assemblyai`, `speechmatics`, `soniox`, `parakeet`, `nvidia`, `omi-health`,
      #   `humain`, `reson8`, `cohere`, `fish`, `fishaudio`, `fish-audio`, `openai`,
      #   `distil-whisper`, and the spellings `omi_health`, `distil_whisper`,
      #   `fish_audio`, `deepgram-flux` and `deepgram_flux`), Deepgram's models written
      #   without the vendor (`flux`, `flux-multi`, `nova-2`, `nova-3` and
      #   `nova-3-medical`), the legacy engine codes `a` and `b`, and `custom` are
      #   reserved. Unique across all Telnyx accounts and cannot be changed after
      #   creation.
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute supported_encodings
      #   Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`,
      #   `alaw`, `opus`, `amr_nb` and `speex`. It must include `linear32`, the format
      #   calls and AI Assistants send. Declaring none (or an empty list) means your
      #   engine receives `linear16`, `linear32`, `mulaw` or `alaw`; to receive `opus`,
      #   `amr_nb` or `speex`, list them.
      #
      #   @return [Array<Symbol, Telnyx::Models::UpdateCommunitySttEngineRequest::SupportedEncoding>, nil]
      optional :supported_encodings,
               -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding] }

      # @!attribute supported_sample_rates
      #   Audio sample rates (Hz) your engine accepts, from 1 to 48000. It must include
      #   `16000`, the rate calls and AI Assistants send. Declaring none (or an empty
      #   list) means your engine receives 8000 or 16000 Hz audio; to receive any other
      #   rate, list it.
      #
      #   @return [Array<Integer>, nil]
      optional :supported_sample_rates, Telnyx::Internal::Type::ArrayOf[Integer]

      # @!attribute visibility
      #   `private`: listed only for the owning organization, and usable only by it while
      #   `status` is `draft` or `active`. `public`: once `status` is `active`, listed for
      #   every organization via `GET /stt_integrations/discoverable` and usable by any
      #   organization, by the engine's `name`. A public engine that is not `active`
      #   (`draft`, `disabled` or `suspended`) is not usable by other organizations.
      #
      #   @return [Symbol, Telnyx::Models::CommunitySttEngineVisibility, nil]
      optional :visibility, enum: -> { Telnyx::CommunitySttEngineVisibility }

      # @!attribute websocket_url
      #   Must be a `wss://` URL with a host on the public internet; the same rules as
      #   when registering.
      #
      #   @return [String, nil]
      optional :websocket_url, String

      # @!method initialize(connect_timeout_ms: nil, contact_email: nil, data_retention_policy_url: nil, default_model: nil, documentation_url: nil, fallback_engine: nil, models: nil, name: nil, supported_encodings: nil, supported_sample_rates: nil, visibility: nil, websocket_url: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::UpdateCommunitySttEngineRequest} for more details.
      #
      #   Every field is optional — only the fields present in the request are changed.
      #   `name`, `websocket_url`, `models`, `default_model` and `visibility` reject an
      #   explicit `null` (they're required on the underlying record); omit a field
      #   entirely to leave it unchanged. Send `null` to clear `documentation_url`,
      #   `contact_email`, `data_retention_policy_url` or `fallback_engine`. `name` is
      #   immutable: send it only if it equals the current name.
      #
      #   @param connect_timeout_ms [Integer]
      #
      #   @param contact_email [String, nil] Send `null` to clear it; omit the field to leave it unchanged.
      #
      #   @param data_retention_policy_url [String, nil] Send `null` to clear it; omit the field to leave it unchanged.
      #
      #   @param default_model [String] The model used when a call names none. Must be the `name` of one of `models`. Re
      #
      #   @param documentation_url [String, nil] An `https://` page where callers learn how to get a key for your engine and how
      #
      #   @param fallback_engine [String, nil] Send `null` to clear it; omit the field to leave it unchanged.
      #
      #   @param models [Array<Telnyx::Models::CommunitySttEngineModel>] The models your engine offers, each with the languages it supports. A caller sel
      #
      #   @param name [String] The engine's unique name, and how you select it: send it as the engine (the star
      #
      #   @param supported_encodings [Array<Symbol, Telnyx::Models::UpdateCommunitySttEngineRequest::SupportedEncoding>] Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`, `alaw
      #
      #   @param supported_sample_rates [Array<Integer>] Audio sample rates (Hz) your engine accepts, from 1 to 48000. It must include `1
      #
      #   @param visibility [Symbol, Telnyx::Models::CommunitySttEngineVisibility] `private`: listed only for the owning organization, and usable only by it while
      #
      #   @param websocket_url [String] Must be a `wss://` URL with a host on the public internet; the same rules as whe

      module SupportedEncoding
        extend Telnyx::Internal::Type::Enum

        LINEAR16 = :linear16
        LINEAR32 = :linear32
        MULAW = :mulaw
        ALAW = :alaw
        OPUS = :opus
        AMR_NB = :amr_nb
        SPEEX = :speex

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
