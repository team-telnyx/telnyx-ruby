# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::SttIntegrations#create
    class SttIntegrationCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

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
      #   @return [String]
      required :name, String

      # @!attribute websocket_url
      #   The engine's WebSocket endpoint. Must be a `wss://` URL with a host on the
      #   public internet: plaintext `ws://`, private, loopback, link-local, shared
      #   (carrier-grade NAT), benchmarking, documentation, multicast and reserved
      #   addresses, numeric spellings of an address other than the plain dotted form, and
      #   internal hostnames (single-label names and names ending in `.local`,
      #   `.internal`, `.consul`, `.svc` or `.telnyx.io`, for example) are rejected. Do
      #   not embed credentials in the URL: a query parameter whose name looks like a
      #   credential (it contains `token`, `key`, `secret`, `password`, `pwd`, `auth`,
      #   `credential` or `bearer`) is rejected, and callers send their own key.
      #
      #   @return [String]
      required :websocket_url, String

      # @!attribute connect_timeout_ms
      #   How long a caller waits for your engine's WebSocket handshake before giving up.
      #
      #   @return [Integer, nil]
      optional :connect_timeout_ms, Integer

      # @!attribute contact_email
      #   Not shown on `GET /stt_integrations/discoverable`; visible only on your own
      #   engine record.
      #
      #   @return [String, nil]
      optional :contact_email, String

      # @!attribute data_retention_policy_url
      #
      #   @return [String, nil]
      optional :data_retention_policy_url, String

      # @!attribute default_model
      #   The model used when a call names none. Must be the `name` of one of `models`.
      #   Required when the engine has more than one model; with a single model it is that
      #   model and may be omitted.
      #
      #   @return [String, nil]
      optional :default_model, String, nil?: true

      # @!attribute documentation_url
      #   An `https://` page where callers learn how to get a key for your engine and how
      #   to use it, with a host and no credentials in it, at most 2048 characters. Shown
      #   in `GET /stt_integrations/discoverable`.
      #
      #   @return [String, nil]
      optional :documentation_url, String

      # @!attribute fallback_engine
      #   Stored for your own reference only — not currently read by any caller, so
      #   setting it has no effect on call behavior yet.
      #
      #   @return [String, nil]
      optional :fallback_engine, String

      # @!attribute supported_encodings
      #   Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`,
      #   `alaw`, `opus`, `amr_nb` and `speex`. It must include `linear32`, the format
      #   calls and AI Assistants send. Declaring none (or an empty list) means your
      #   engine receives `linear16`, `linear32`, `mulaw` or `alaw`; to receive `opus`,
      #   `amr_nb` or `speex`, list them.
      #
      #   @return [Array<Symbol, Telnyx::Models::SttIntegrationCreateParams::SupportedEncoding>, nil]
      optional :supported_encodings,
               -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::SttIntegrationCreateParams::SupportedEncoding] }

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

      # @!method initialize(models:, name:, websocket_url:, connect_timeout_ms: nil, contact_email: nil, data_retention_policy_url: nil, default_model: nil, documentation_url: nil, fallback_engine: nil, supported_encodings: nil, supported_sample_rates: nil, visibility: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::SttIntegrationCreateParams} for more details.
      #
      #   @param models [Array<Telnyx::Models::CommunitySttEngineModel>] The models your engine offers, each with the languages it supports. A caller sel
      #
      #   @param name [String] The engine's unique name, and how you select it: send it as the engine (the star
      #
      #   @param websocket_url [String] The engine's WebSocket endpoint. Must be a `wss://` URL with a host on the publi
      #
      #   @param connect_timeout_ms [Integer] How long a caller waits for your engine's WebSocket handshake before giving up.
      #
      #   @param contact_email [String] Not shown on `GET /stt_integrations/discoverable`; visible only on your own engi
      #
      #   @param data_retention_policy_url [String]
      #
      #   @param default_model [String, nil] The model used when a call names none. Must be the `name` of one of `models`. Re
      #
      #   @param documentation_url [String] An `https://` page where callers learn how to get a key for your engine and how
      #
      #   @param fallback_engine [String] Stored for your own reference only — not currently read by any caller, so settin
      #
      #   @param supported_encodings [Array<Symbol, Telnyx::Models::SttIntegrationCreateParams::SupportedEncoding>] Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`, `alaw
      #
      #   @param supported_sample_rates [Array<Integer>] Audio sample rates (Hz) your engine accepts, from 1 to 48000. It must include `1
      #
      #   @param visibility [Symbol, Telnyx::Models::CommunitySttEngineVisibility] `private`: listed only for the owning organization, and usable only by it while
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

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
