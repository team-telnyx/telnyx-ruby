# typed: strong

module Telnyx
  module Models
    class UpdateCommunitySttEngineRequest < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::UpdateCommunitySttEngineRequest,
            Telnyx::Internal::AnyHash
          )
        end

      sig { returns(T.nilable(Integer)) }
      attr_reader :connect_timeout_ms

      sig { params(connect_timeout_ms: Integer).void }
      attr_writer :connect_timeout_ms

      # Send `null` to clear it; omit the field to leave it unchanged.
      sig { returns(T.nilable(String)) }
      attr_accessor :contact_email

      # Send `null` to clear it; omit the field to leave it unchanged.
      sig { returns(T.nilable(String)) }
      attr_accessor :data_retention_policy_url

      # The model used when a call names none. Must be the `name` of one of `models`.
      # Required when the engine has more than one model; with a single model it is that
      # model and may be omitted.
      sig { returns(T.nilable(String)) }
      attr_reader :default_model

      sig { params(default_model: String).void }
      attr_writer :default_model

      # An `https://` page where callers learn how to get a key for your engine and how
      # to use it, with a host and no credentials in it, at most 2048 characters. Send
      # `null` to clear it; omit the field to leave it unchanged.
      sig { returns(T.nilable(String)) }
      attr_accessor :documentation_url

      # Send `null` to clear it; omit the field to leave it unchanged.
      sig { returns(T.nilable(String)) }
      attr_accessor :fallback_engine

      # The models your engine offers, each with the languages it supports. A caller
      # selects one by sending its `name` as `model` next to the engine's name; your
      # engine receives it as the `model` connect parameter. At least one, up to 20;
      # each `name` is 1-32 characters: lowercase letters, digits, hyphens, underscores
      # and dots, starting with a letter or digit. A model's `supported_languages` is
      # its own list: a model that lists none accepts any language. Models and their
      # languages are reviewed with the engine: changing them requires re-approval.
      # Sending `models` replaces the whole list.
      sig { returns(T.nilable(T::Array[Telnyx::CommunitySttEngineModel])) }
      attr_reader :models

      sig do
        params(models: T::Array[Telnyx::CommunitySttEngineModel::OrHash]).void
      end
      attr_writer :models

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
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`,
      # `alaw`, `opus`, `amr_nb` and `speex`. It must include `linear32`, the format
      # calls and AI Assistants send. Declaring none (or an empty list) means your
      # engine receives `linear16`, `linear32`, `mulaw` or `alaw`; to receive `opus`,
      # `amr_nb` or `speex`, list them.
      sig do
        returns(
          T.nilable(
            T::Array[
              Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::OrSymbol
            ]
          )
        )
      end
      attr_reader :supported_encodings

      sig do
        params(
          supported_encodings:
            T::Array[
              Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::OrSymbol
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

      # Must be a `wss://` URL with a host on the public internet; the same rules as
      # when registering.
      sig { returns(T.nilable(String)) }
      attr_reader :websocket_url

      sig { params(websocket_url: String).void }
      attr_writer :websocket_url

      # Every field is optional — only the fields present in the request are changed.
      # `name`, `websocket_url`, `models`, `default_model` and `visibility` reject an
      # explicit `null` (they're required on the underlying record); omit a field
      # entirely to leave it unchanged. Send `null` to clear `documentation_url`,
      # `contact_email`, `data_retention_policy_url` or `fallback_engine`. `name` is
      # immutable: send it only if it equals the current name.
      sig do
        params(
          connect_timeout_ms: Integer,
          contact_email: T.nilable(String),
          data_retention_policy_url: T.nilable(String),
          default_model: String,
          documentation_url: T.nilable(String),
          fallback_engine: T.nilable(String),
          models: T::Array[Telnyx::CommunitySttEngineModel::OrHash],
          name: String,
          supported_encodings:
            T::Array[
              Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::OrSymbol
            ],
          supported_sample_rates: T::Array[Integer],
          visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol,
          websocket_url: String
        ).returns(T.attached_class)
      end
      def self.new(
        connect_timeout_ms: nil,
        # Send `null` to clear it; omit the field to leave it unchanged.
        contact_email: nil,
        # Send `null` to clear it; omit the field to leave it unchanged.
        data_retention_policy_url: nil,
        # The model used when a call names none. Must be the `name` of one of `models`.
        # Required when the engine has more than one model; with a single model it is that
        # model and may be omitted.
        default_model: nil,
        # An `https://` page where callers learn how to get a key for your engine and how
        # to use it, with a host and no credentials in it, at most 2048 characters. Send
        # `null` to clear it; omit the field to leave it unchanged.
        documentation_url: nil,
        # Send `null` to clear it; omit the field to leave it unchanged.
        fallback_engine: nil,
        # The models your engine offers, each with the languages it supports. A caller
        # selects one by sending its `name` as `model` next to the engine's name; your
        # engine receives it as the `model` connect parameter. At least one, up to 20;
        # each `name` is 1-32 characters: lowercase letters, digits, hyphens, underscores
        # and dots, starting with a letter or digit. A model's `supported_languages` is
        # its own list: a model that lists none accepts any language. Models and their
        # languages are reviewed with the engine: changing them requires re-approval.
        # Sending `models` replaces the whole list.
        models: nil,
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
        name: nil,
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
        # Must be a `wss://` URL with a host on the public internet; the same rules as
        # when registering.
        websocket_url: nil
      )
      end

      sig do
        override.returns(
          {
            connect_timeout_ms: Integer,
            contact_email: T.nilable(String),
            data_retention_policy_url: T.nilable(String),
            default_model: String,
            documentation_url: T.nilable(String),
            fallback_engine: T.nilable(String),
            models: T::Array[Telnyx::CommunitySttEngineModel],
            name: String,
            supported_encodings:
              T::Array[
                Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::OrSymbol
              ],
            supported_sample_rates: T::Array[Integer],
            visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol,
            websocket_url: String
          }
        )
      end
      def to_hash
      end

      module SupportedEncoding
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LINEAR16 =
          T.let(
            :linear16,
            Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::TaggedSymbol
          )
        LINEAR32 =
          T.let(
            :linear32,
            Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::TaggedSymbol
          )
        MULAW =
          T.let(
            :mulaw,
            Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::TaggedSymbol
          )
        ALAW =
          T.let(
            :alaw,
            Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::TaggedSymbol
          )
        OPUS =
          T.let(
            :opus,
            Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::TaggedSymbol
          )
        AMR_NB =
          T.let(
            :amr_nb,
            Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::TaggedSymbol
          )
        SPEEX =
          T.let(
            :speex,
            Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::UpdateCommunitySttEngineRequest::SupportedEncoding::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
