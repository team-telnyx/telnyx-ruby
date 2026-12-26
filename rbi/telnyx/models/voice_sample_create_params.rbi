# typed: strong

module Telnyx
  module Models
    class VoiceSampleCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::VoiceSampleCreateParams, Telnyx::Internal::AnyHash)
        end

      # Reference audio file. Supported formats: WAV, MP3, FLAC, OGG, M4A. Maximum size:
      # 20MB. Trimmed to 60 seconds.
      sig { returns(Telnyx::Internal::FileInput) }
      attr_accessor :audio_file

      # ISO 639-1 language spoken in the sample (for example `en` or `ar`). Must be
      # supported by at least one voice clone model. A regional code such as `en-US` is
      # stored as its base code (`en`); each voice clone maps it to its model's form.
      sig { returns(String) }
      attr_accessor :language

      # Name of the voice sample. Must not be blank and must be unique per organization.
      sig { returns(String) }
      attr_accessor :name

      # Optional exact transcript of the uploaded audio.
      sig { returns(T.nilable(String)) }
      attr_reader :ref_text

      sig { params(ref_text: String).void }
      attr_writer :ref_text

      sig do
        params(
          audio_file: Telnyx::Internal::FileInput,
          language: String,
          name: String,
          ref_text: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Reference audio file. Supported formats: WAV, MP3, FLAC, OGG, M4A. Maximum size:
        # 20MB. Trimmed to 60 seconds.
        audio_file:,
        # ISO 639-1 language spoken in the sample (for example `en` or `ar`). Must be
        # supported by at least one voice clone model. A regional code such as `en-US` is
        # stored as its base code (`en`); each voice clone maps it to its model's form.
        language:,
        # Name of the voice sample. Must not be blank and must be unique per organization.
        name:,
        # Optional exact transcript of the uploaded audio.
        ref_text: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            audio_file: Telnyx::Internal::FileInput,
            language: String,
            name: String,
            ref_text: String,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
