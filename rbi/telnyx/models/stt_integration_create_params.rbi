# typed: strong

module Telnyx
  module Models
    class SttIntegrationCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::SttIntegrationCreateParams, Telnyx::Internal::AnyHash)
        end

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

      # The engine's unique name, and how you select it: send it as the engine (the
      # start of `model` on an assistant, `<name>` or `<name>/<model>`;
      # `transcription_engine` on Call Control and WebSocket streaming;
      # `transcriptionEngine` in TeXML) together with your own key (`api_key_ref`). 1-64
      # characters: lowercase letters, digits, hyphens and underscores, starting with a
      # letter or digit. Vendor names (`deepgram`, `azure`, `telnyx`, `google`, `xai`,
      # `assemblyai`, `speechmatics`, `soniox`, `parakeet`, `nvidia`, `omi-health`,
      # `humain`, `reson8`, `cohere`, `fish`, `fishaudio`, `fish-audio`, `openai`,
      # `distil-whisper`, and the spellings `omi_health`, `distil_whisper`,
      # `fish_audio`, `deepgram-flux` and `deepgram_flux`), Deepgram's models written
      # without the vendor (`flux`, `flux-multi`, `nova-2`, `nova-3` and
      # `nova-3-medical`), the legacy engine codes `a` and `b`, and `custom` are
      # reserved. Unique across all Telnyx accounts and cannot be changed after
      # creation.
      sig { returns(String) }
      attr_accessor :name

      # The engine's WebSocket endpoint. Must be a `wss://` URL with a host on the
      # public internet: plaintext `ws://`, private, loopback, link-local, shared
      # (carrier-grade NAT), benchmarking, documentation, multicast and reserved
      # addresses, numeric spellings of an address other than the plain dotted form, and
      # internal hostnames (single-label names and names ending in `.local`,
      # `.internal`, `.consul`, `.svc` or `.telnyx.io`, for example) are rejected. Do
      # not embed credentials in the URL: a query parameter whose name looks like a
      # credential (it contains `token`, `key`, `secret`, `password`, `pwd`, `auth`,
      # `credential` or `bearer`) is rejected, and callers send their own key.
      sig { returns(String) }
      attr_accessor :websocket_url

      # How long a caller waits for your engine's WebSocket handshake before giving up.
      sig { returns(T.nilable(Integer)) }
      attr_reader :connect_timeout_ms

      sig { params(connect_timeout_ms: Integer).void }
      attr_writer :connect_timeout_ms

      # Not shown on `GET /stt_integrations/discoverable`; visible only on your own
      # engine record.
      sig { returns(T.nilable(String)) }
      attr_reader :contact_email

      sig { params(contact_email: String).void }
      attr_writer :contact_email

      sig { returns(T.nilable(String)) }
      attr_reader :data_retention_policy_url

      sig { params(data_retention_policy_url: String).void }
      attr_writer :data_retention_policy_url

      # The model used when a call names none. Must be the `name` of one of `models`.
      # Required when the engine has more than one model; with a single model it is that
      # model and may be omitted.
      sig { returns(T.nilable(String)) }
      attr_accessor :default_model

      # An `https://` page where callers learn how to get a key for your engine and how
      # to use it, with a host and no credentials in it, at most 2048 characters. Shown
      # in `GET /stt_integrations/discoverable`.
      sig { returns(T.nilable(String)) }
      attr_reader :documentation_url

      sig { params(documentation_url: String).void }
      attr_writer :documentation_url

      # Stored for your own reference only — not currently read by any caller, so
      # setting it has no effect on call behavior yet.
      sig { returns(T.nilable(String)) }
      attr_reader :fallback_engine

      sig { params(fallback_engine: String).void }
      attr_writer :fallback_engine

      # Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`,
      # `alaw`, `opus`, `amr_nb` and `speex`. It must include `linear32`, the format
      # calls and AI Assistants send. Declaring none (or an empty list) means your
      # engine receives `linear16`, `linear32`, `mulaw` or `alaw`; to receive `opus`,
      # `amr_nb` or `speex`, list them.
      sig do
        returns(
          T.nilable(
            T::Array[
              Telnyx::SttIntegrationCreateParams::SupportedEncoding::OrSymbol
            ]
          )
        )
      end
      attr_reader :supported_encodings

      sig do
        params(
          supported_encodings:
            T::Array[
              Telnyx::SttIntegrationCreateParams::SupportedEncoding::OrSymbol
            ]
        ).void
      end
      attr_writer :supported_encodings

      # Audio sample rates (Hz) your engine accepts, from 1 to 48000. It must include
      # `16000`, the rate calls and AI Assistants send. Declaring none (or an empty
      # list) means your engine receives 8000 or 16000 Hz audio; to receive any other
      # rate, list it.
      sig { returns(T.nilable(T::Array[Integer])) }
      attr_reader :supported_sample_rates

      sig { params(supported_sample_rates: T::Array[Integer]).void }
      attr_writer :supported_sample_rates

      # `private`: listed only for the owning organization, and usable only by it while
      # `status` is `draft` or `active`. `public`: once `status` is `active`, listed for
      # every organization via `GET /stt_integrations/discoverable` and usable by any
      # organization, by the engine's `name`. A public engine that is not `active`
      # (`draft`, `disabled` or `suspended`) is not usable by other organizations.
      sig { returns(T.nilable(Telnyx::CommunitySttEngineVisibility::OrSymbol)) }
      attr_reader :visibility

      sig do
        params(visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol).void
      end
      attr_writer :visibility

      sig do
        params(
          models: T::Array[Telnyx::CommunitySttEngineModel::OrHash],
          name: String,
          websocket_url: String,
          connect_timeout_ms: Integer,
          contact_email: String,
          data_retention_policy_url: String,
          default_model: T.nilable(String),
          documentation_url: String,
          fallback_engine: String,
          supported_encodings:
            T::Array[
              Telnyx::SttIntegrationCreateParams::SupportedEncoding::OrSymbol
            ],
          supported_sample_rates: T::Array[Integer],
          visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The models your engine offers, each with the languages it supports. A caller
        # selects one by sending its `name` as `model` next to the engine's name; your
        # engine receives it as the `model` connect parameter. At least one, up to 20;
        # each `name` is 1-32 characters: lowercase letters, digits, hyphens, underscores
        # and dots, starting with a letter or digit. A model's `supported_languages` is
        # its own list: a model that lists none accepts any language. Models and their
        # languages are reviewed with the engine: changing them requires re-approval.
        # Sending `models` replaces the whole list.
        models:,
        # The engine's unique name, and how you select it: send it as the engine (the
        # start of `model` on an assistant, `<name>` or `<name>/<model>`;
        # `transcription_engine` on Call Control and WebSocket streaming;
        # `transcriptionEngine` in TeXML) together with your own key (`api_key_ref`). 1-64
        # characters: lowercase letters, digits, hyphens and underscores, starting with a
        # letter or digit. Vendor names (`deepgram`, `azure`, `telnyx`, `google`, `xai`,
        # `assemblyai`, `speechmatics`, `soniox`, `parakeet`, `nvidia`, `omi-health`,
        # `humain`, `reson8`, `cohere`, `fish`, `fishaudio`, `fish-audio`, `openai`,
        # `distil-whisper`, and the spellings `omi_health`, `distil_whisper`,
        # `fish_audio`, `deepgram-flux` and `deepgram_flux`), Deepgram's models written
        # without the vendor (`flux`, `flux-multi`, `nova-2`, `nova-3` and
        # `nova-3-medical`), the legacy engine codes `a` and `b`, and `custom` are
        # reserved. Unique across all Telnyx accounts and cannot be changed after
        # creation.
        name:,
        # The engine's WebSocket endpoint. Must be a `wss://` URL with a host on the
        # public internet: plaintext `ws://`, private, loopback, link-local, shared
        # (carrier-grade NAT), benchmarking, documentation, multicast and reserved
        # addresses, numeric spellings of an address other than the plain dotted form, and
        # internal hostnames (single-label names and names ending in `.local`,
        # `.internal`, `.consul`, `.svc` or `.telnyx.io`, for example) are rejected. Do
        # not embed credentials in the URL: a query parameter whose name looks like a
        # credential (it contains `token`, `key`, `secret`, `password`, `pwd`, `auth`,
        # `credential` or `bearer`) is rejected, and callers send their own key.
        websocket_url:,
        # How long a caller waits for your engine's WebSocket handshake before giving up.
        connect_timeout_ms: nil,
        # Not shown on `GET /stt_integrations/discoverable`; visible only on your own
        # engine record.
        contact_email: nil,
        data_retention_policy_url: nil,
        # The model used when a call names none. Must be the `name` of one of `models`.
        # Required when the engine has more than one model; with a single model it is that
        # model and may be omitted.
        default_model: nil,
        # An `https://` page where callers learn how to get a key for your engine and how
        # to use it, with a host and no credentials in it, at most 2048 characters. Shown
        # in `GET /stt_integrations/discoverable`.
        documentation_url: nil,
        # Stored for your own reference only — not currently read by any caller, so
        # setting it has no effect on call behavior yet.
        fallback_engine: nil,
        # Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`,
        # `alaw`, `opus`, `amr_nb` and `speex`. It must include `linear32`, the format
        # calls and AI Assistants send. Declaring none (or an empty list) means your
        # engine receives `linear16`, `linear32`, `mulaw` or `alaw`; to receive `opus`,
        # `amr_nb` or `speex`, list them.
        supported_encodings: nil,
        # Audio sample rates (Hz) your engine accepts, from 1 to 48000. It must include
        # `16000`, the rate calls and AI Assistants send. Declaring none (or an empty
        # list) means your engine receives 8000 or 16000 Hz audio; to receive any other
        # rate, list it.
        supported_sample_rates: nil,
        # `private`: listed only for the owning organization, and usable only by it while
        # `status` is `draft` or `active`. `public`: once `status` is `active`, listed for
        # every organization via `GET /stt_integrations/discoverable` and usable by any
        # organization, by the engine's `name`. A public engine that is not `active`
        # (`draft`, `disabled` or `suspended`) is not usable by other organizations.
        visibility: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            models: T::Array[Telnyx::CommunitySttEngineModel],
            name: String,
            websocket_url: String,
            connect_timeout_ms: Integer,
            contact_email: String,
            data_retention_policy_url: String,
            default_model: T.nilable(String),
            documentation_url: String,
            fallback_engine: String,
            supported_encodings:
              T::Array[
                Telnyx::SttIntegrationCreateParams::SupportedEncoding::OrSymbol
              ],
            supported_sample_rates: T::Array[Integer],
            visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      module SupportedEncoding
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::SttIntegrationCreateParams::SupportedEncoding)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LINEAR16 =
          T.let(
            :linear16,
            Telnyx::SttIntegrationCreateParams::SupportedEncoding::TaggedSymbol
          )
        LINEAR32 =
          T.let(
            :linear32,
            Telnyx::SttIntegrationCreateParams::SupportedEncoding::TaggedSymbol
          )
        MULAW =
          T.let(
            :mulaw,
            Telnyx::SttIntegrationCreateParams::SupportedEncoding::TaggedSymbol
          )
        ALAW =
          T.let(
            :alaw,
            Telnyx::SttIntegrationCreateParams::SupportedEncoding::TaggedSymbol
          )
        OPUS =
          T.let(
            :opus,
            Telnyx::SttIntegrationCreateParams::SupportedEncoding::TaggedSymbol
          )
        AMR_NB =
          T.let(
            :amr_nb,
            Telnyx::SttIntegrationCreateParams::SupportedEncoding::TaggedSymbol
          )
        SPEEX =
          T.let(
            :speex,
            Telnyx::SttIntegrationCreateParams::SupportedEncoding::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::SttIntegrationCreateParams::SupportedEncoding::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
