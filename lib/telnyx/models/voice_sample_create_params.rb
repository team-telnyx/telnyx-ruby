# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::VoiceSamples#create
    class VoiceSampleCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute audio_file
      #   Reference audio file. Supported formats: WAV, MP3, FLAC, OGG, M4A. Maximum size:
      #   20MB. Trimmed to 60 seconds.
      #
      #   @return [Pathname, StringIO, IO, String, Telnyx::FilePart]
      required :audio_file, Telnyx::Internal::Type::FileInput

      # @!attribute language
      #   ISO 639-1 language spoken in the sample (for example `en` or `ar`). Must be
      #   supported by at least one voice clone model. A regional code such as `en-US` is
      #   stored as its base code (`en`); each voice clone maps it to its model's form.
      #
      #   @return [String]
      required :language, String

      # @!attribute name
      #   Name of the voice sample. Must not be blank and must be unique per organization.
      #
      #   @return [String]
      required :name, String

      # @!attribute ref_text
      #   Optional exact transcript of the uploaded audio.
      #
      #   @return [String, nil]
      optional :ref_text, String

      # @!method initialize(audio_file:, language:, name:, ref_text: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::VoiceSampleCreateParams} for more details.
      #
      #   @param audio_file [Pathname, StringIO, IO, String, Telnyx::FilePart] Reference audio file. Supported formats: WAV, MP3, FLAC, OGG, M4A. Maximum size:
      #
      #   @param language [String] ISO 639-1 language spoken in the sample (for example `en` or `ar`). Must be supp
      #
      #   @param name [String] Name of the voice sample. Must not be blank and must be unique per organization.
      #
      #   @param ref_text [String] Optional exact transcript of the uploaded audio.
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
