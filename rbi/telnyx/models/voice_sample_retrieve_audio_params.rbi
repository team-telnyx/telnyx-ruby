# typed: strong

module Telnyx
  module Models
    class VoiceSampleRetrieveAudioParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Telnyx::VoiceSampleRetrieveAudioParams,
            Telnyx::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      # Clone language to check against the target model, as on
      # `POST /voice_clones/from_sample`. Defaults to the voice sample's language,
      # mapped to the model's language code. A language the model doesn't support
      # returns `422` with `source.pointer` `/language`. On `/audio`, ignored without
      # `model_id`.
      sig { returns(T.nilable(String)) }
      attr_reader :language

      sig { params(language: String).void }
      attr_writer :language

      # Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`,
      # `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble` with `Pro`,
      # `Turbo`, or `Urdu`. Any other pair returns `422`. On `/reference`, defaults to
      # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`. On `/audio`, omit
      # it to download the full stored recording.
      sig do
        returns(
          T.nilable(Telnyx::VoiceSampleRetrieveAudioParams::ModelID::OrSymbol)
        )
      end
      attr_reader :model_id

      sig do
        params(
          model_id: Telnyx::VoiceSampleRetrieveAudioParams::ModelID::OrSymbol
        ).void
      end
      attr_writer :model_id

      # Provider of the target model. Defaults to `telnyx`.
      sig do
        returns(
          T.nilable(Telnyx::VoiceSampleRetrieveAudioParams::Provider::OrSymbol)
        )
      end
      attr_reader :provider

      sig do
        params(
          provider: Telnyx::VoiceSampleRetrieveAudioParams::Provider::OrSymbol
        ).void
      end
      attr_writer :provider

      sig do
        params(
          id: String,
          language: String,
          model_id: Telnyx::VoiceSampleRetrieveAudioParams::ModelID::OrSymbol,
          provider: Telnyx::VoiceSampleRetrieveAudioParams::Provider::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # Clone language to check against the target model, as on
        # `POST /voice_clones/from_sample`. Defaults to the voice sample's language,
        # mapped to the model's language code. A language the model doesn't support
        # returns `422` with `source.pointer` `/language`. On `/audio`, ignored without
        # `model_id`.
        language: nil,
        # Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`,
        # `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble` with `Pro`,
        # `Turbo`, or `Urdu`. Any other pair returns `422`. On `/reference`, defaults to
        # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`. On `/audio`, omit
        # it to download the full stored recording.
        model_id: nil,
        # Provider of the target model. Defaults to `telnyx`.
        provider: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            language: String,
            model_id: Telnyx::VoiceSampleRetrieveAudioParams::ModelID::OrSymbol,
            provider:
              Telnyx::VoiceSampleRetrieveAudioParams::Provider::OrSymbol,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`,
      # `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble` with `Pro`,
      # `Turbo`, or `Urdu`. Any other pair returns `422`. On `/reference`, defaults to
      # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`. On `/audio`, omit
      # it to download the full stored recording.
      module ModelID
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::VoiceSampleRetrieveAudioParams::ModelID)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        QWEN3_TTS =
          T.let(
            :Qwen3TTS,
            Telnyx::VoiceSampleRetrieveAudioParams::ModelID::TaggedSymbol
          )
        ULTRA =
          T.let(
            :Ultra,
            Telnyx::VoiceSampleRetrieveAudioParams::ModelID::TaggedSymbol
          )
        BAYAN =
          T.let(
            :Bayan,
            Telnyx::VoiceSampleRetrieveAudioParams::ModelID::TaggedSymbol
          )
        SPEECH_2_8_TURBO =
          T.let(
            :"speech-2.8-turbo",
            Telnyx::VoiceSampleRetrieveAudioParams::ModelID::TaggedSymbol
          )
        PRO =
          T.let(
            :Pro,
            Telnyx::VoiceSampleRetrieveAudioParams::ModelID::TaggedSymbol
          )
        TURBO =
          T.let(
            :Turbo,
            Telnyx::VoiceSampleRetrieveAudioParams::ModelID::TaggedSymbol
          )
        URDU =
          T.let(
            :Urdu,
            Telnyx::VoiceSampleRetrieveAudioParams::ModelID::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::VoiceSampleRetrieveAudioParams::ModelID::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Provider of the target model. Defaults to `telnyx`.
      module Provider
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::VoiceSampleRetrieveAudioParams::Provider)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TELNYX =
          T.let(
            :telnyx,
            Telnyx::VoiceSampleRetrieveAudioParams::Provider::TaggedSymbol
          )
        MINIMAX =
          T.let(
            :minimax,
            Telnyx::VoiceSampleRetrieveAudioParams::Provider::TaggedSymbol
          )
        RESEMBLE =
          T.let(
            :resemble,
            Telnyx::VoiceSampleRetrieveAudioParams::Provider::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::VoiceSampleRetrieveAudioParams::Provider::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
