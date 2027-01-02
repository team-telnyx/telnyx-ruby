# typed: strong

module Telnyx
  module Models
    class VoiceSampleRetrieveReferenceParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Telnyx::VoiceSampleRetrieveReferenceParams,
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
          T.nilable(
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::OrSymbol
          )
        )
      end
      attr_reader :model_id

      sig do
        params(
          model_id:
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::OrSymbol
        ).void
      end
      attr_writer :model_id

      # Provider of the target model. Defaults to `telnyx`.
      sig do
        returns(
          T.nilable(
            Telnyx::VoiceSampleRetrieveReferenceParams::Provider::OrSymbol
          )
        )
      end
      attr_reader :provider

      sig do
        params(
          provider:
            Telnyx::VoiceSampleRetrieveReferenceParams::Provider::OrSymbol
        ).void
      end
      attr_writer :provider

      sig do
        params(
          id: String,
          language: String,
          model_id:
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::OrSymbol,
          provider:
            Telnyx::VoiceSampleRetrieveReferenceParams::Provider::OrSymbol,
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
            model_id:
              Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::OrSymbol,
            provider:
              Telnyx::VoiceSampleRetrieveReferenceParams::Provider::OrSymbol,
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
            T.all(Symbol, Telnyx::VoiceSampleRetrieveReferenceParams::ModelID)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        QWEN3_TTS =
          T.let(
            :Qwen3TTS,
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::TaggedSymbol
          )
        ULTRA =
          T.let(
            :Ultra,
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::TaggedSymbol
          )
        BAYAN =
          T.let(
            :Bayan,
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::TaggedSymbol
          )
        SPEECH_2_8_TURBO =
          T.let(
            :"speech-2.8-turbo",
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::TaggedSymbol
          )
        PRO =
          T.let(
            :Pro,
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::TaggedSymbol
          )
        TURBO =
          T.let(
            :Turbo,
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::TaggedSymbol
          )
        URDU =
          T.let(
            :Urdu,
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::TaggedSymbol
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
            T.all(Symbol, Telnyx::VoiceSampleRetrieveReferenceParams::Provider)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TELNYX =
          T.let(
            :telnyx,
            Telnyx::VoiceSampleRetrieveReferenceParams::Provider::TaggedSymbol
          )
        MINIMAX =
          T.let(
            :minimax,
            Telnyx::VoiceSampleRetrieveReferenceParams::Provider::TaggedSymbol
          )
        RESEMBLE =
          T.let(
            :resemble,
            Telnyx::VoiceSampleRetrieveReferenceParams::Provider::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::VoiceSampleRetrieveReferenceParams::Provider::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
