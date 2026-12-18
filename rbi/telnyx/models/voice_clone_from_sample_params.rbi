# typed: strong

module Telnyx
  module Models
    class VoiceCloneFromSampleParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::VoiceCloneFromSampleParams, Telnyx::Internal::AnyHash)
        end

      # Name for the voice clone. Must not be blank and must be unique per organization
      # and provider.
      sig { returns(String) }
      attr_accessor :name

      # UUID of the voice sample to clone from.
      sig { returns(String) }
      attr_accessor :voice_sample_id

      # Gender of the voice clone.
      sig do
        returns(T.nilable(Telnyx::VoiceCloneFromSampleParams::Gender::OrSymbol))
      end
      attr_reader :gender

      sig do
        params(
          gender: Telnyx::VoiceCloneFromSampleParams::Gender::OrSymbol
        ).void
      end
      attr_writer :gender

      # Optional custom label describing the voice style.
      sig { returns(T.nilable(String)) }
      attr_reader :label

      sig { params(label: String).void }
      attr_writer :label

      # Clone language. Defaults to the voice sample's language, mapped to the model's
      # language code (for example `en` becomes `en-US` for Resemble `Pro`). A language
      # the model doesn't support returns `422`.
      sig { returns(T.nilable(String)) }
      attr_reader :language

      sig { params(language: String).void }
      attr_writer :language

      # Model to clone with. Valid `provider` and `model_id` pairs: `telnyx` with
      # `Qwen3TTS`, `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble`
      # with `Pro`, `Turbo`, or `Urdu`. Any other pair returns `422`. Defaults to
      # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`; required for
      # `resemble`.
      sig do
        returns(
          T.nilable(Telnyx::VoiceCloneFromSampleParams::ModelID::OrSymbol)
        )
      end
      attr_reader :model_id

      sig do
        params(
          model_id: Telnyx::VoiceCloneFromSampleParams::ModelID::OrSymbol
        ).void
      end
      attr_writer :model_id

      # Voice clone provider. Defaults to `telnyx`.
      sig do
        returns(
          T.nilable(Telnyx::VoiceCloneFromSampleParams::Provider::OrSymbol)
        )
      end
      attr_reader :provider

      sig do
        params(
          provider: Telnyx::VoiceCloneFromSampleParams::Provider::OrSymbol
        ).void
      end
      attr_writer :provider

      # Exact transcript of this model's cut, overriding the automatic one. Preview the
      # cut and its transcript with `GET /voice_samples/{id}/reference`. When omitted,
      # the sample's own `ref_text` is used if the cut keeps the whole sample; otherwise
      # the cut is transcribed automatically, in US data locality only. Bayan needs a
      # transcript, so outside US data locality pass `ref_text` unless the sample's own
      # `ref_text` applies.
      sig { returns(T.nilable(String)) }
      attr_reader :ref_text

      sig { params(ref_text: String).void }
      attr_writer :ref_text

      sig do
        params(
          name: String,
          voice_sample_id: String,
          gender: Telnyx::VoiceCloneFromSampleParams::Gender::OrSymbol,
          label: String,
          language: String,
          model_id: Telnyx::VoiceCloneFromSampleParams::ModelID::OrSymbol,
          provider: Telnyx::VoiceCloneFromSampleParams::Provider::OrSymbol,
          ref_text: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Name for the voice clone. Must not be blank and must be unique per organization
        # and provider.
        name:,
        # UUID of the voice sample to clone from.
        voice_sample_id:,
        # Gender of the voice clone.
        gender: nil,
        # Optional custom label describing the voice style.
        label: nil,
        # Clone language. Defaults to the voice sample's language, mapped to the model's
        # language code (for example `en` becomes `en-US` for Resemble `Pro`). A language
        # the model doesn't support returns `422`.
        language: nil,
        # Model to clone with. Valid `provider` and `model_id` pairs: `telnyx` with
        # `Qwen3TTS`, `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble`
        # with `Pro`, `Turbo`, or `Urdu`. Any other pair returns `422`. Defaults to
        # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`; required for
        # `resemble`.
        model_id: nil,
        # Voice clone provider. Defaults to `telnyx`.
        provider: nil,
        # Exact transcript of this model's cut, overriding the automatic one. Preview the
        # cut and its transcript with `GET /voice_samples/{id}/reference`. When omitted,
        # the sample's own `ref_text` is used if the cut keeps the whole sample; otherwise
        # the cut is transcribed automatically, in US data locality only. Bayan needs a
        # transcript, so outside US data locality pass `ref_text` unless the sample's own
        # `ref_text` applies.
        ref_text: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            name: String,
            voice_sample_id: String,
            gender: Telnyx::VoiceCloneFromSampleParams::Gender::OrSymbol,
            label: String,
            language: String,
            model_id: Telnyx::VoiceCloneFromSampleParams::ModelID::OrSymbol,
            provider: Telnyx::VoiceCloneFromSampleParams::Provider::OrSymbol,
            ref_text: String,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Gender of the voice clone.
      module Gender
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::VoiceCloneFromSampleParams::Gender)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        MALE =
          T.let(:male, Telnyx::VoiceCloneFromSampleParams::Gender::TaggedSymbol)
        FEMALE =
          T.let(
            :female,
            Telnyx::VoiceCloneFromSampleParams::Gender::TaggedSymbol
          )
        NEUTRAL =
          T.let(
            :neutral,
            Telnyx::VoiceCloneFromSampleParams::Gender::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::VoiceCloneFromSampleParams::Gender::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Model to clone with. Valid `provider` and `model_id` pairs: `telnyx` with
      # `Qwen3TTS`, `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble`
      # with `Pro`, `Turbo`, or `Urdu`. Any other pair returns `422`. Defaults to
      # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`; required for
      # `resemble`.
      module ModelID
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::VoiceCloneFromSampleParams::ModelID)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        QWEN3_TTS =
          T.let(
            :Qwen3TTS,
            Telnyx::VoiceCloneFromSampleParams::ModelID::TaggedSymbol
          )
        ULTRA =
          T.let(
            :Ultra,
            Telnyx::VoiceCloneFromSampleParams::ModelID::TaggedSymbol
          )
        BAYAN =
          T.let(
            :Bayan,
            Telnyx::VoiceCloneFromSampleParams::ModelID::TaggedSymbol
          )
        SPEECH_2_8_TURBO =
          T.let(
            :"speech-2.8-turbo",
            Telnyx::VoiceCloneFromSampleParams::ModelID::TaggedSymbol
          )
        PRO =
          T.let(:Pro, Telnyx::VoiceCloneFromSampleParams::ModelID::TaggedSymbol)
        TURBO =
          T.let(
            :Turbo,
            Telnyx::VoiceCloneFromSampleParams::ModelID::TaggedSymbol
          )
        URDU =
          T.let(
            :Urdu,
            Telnyx::VoiceCloneFromSampleParams::ModelID::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::VoiceCloneFromSampleParams::ModelID::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Voice clone provider. Defaults to `telnyx`.
      module Provider
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::VoiceCloneFromSampleParams::Provider)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TELNYX =
          T.let(
            :telnyx,
            Telnyx::VoiceCloneFromSampleParams::Provider::TaggedSymbol
          )
        MINIMAX =
          T.let(
            :minimax,
            Telnyx::VoiceCloneFromSampleParams::Provider::TaggedSymbol
          )
        RESEMBLE =
          T.let(
            :resemble,
            Telnyx::VoiceCloneFromSampleParams::Provider::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::VoiceCloneFromSampleParams::Provider::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
