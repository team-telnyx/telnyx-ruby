# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::VoiceSamples#from_clone
    class VoiceSampleFromCloneParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute voice_clone_id
      #   UUID of an uploaded voice clone of this organization.
      #
      #   @return [String]
      required :voice_clone_id, String

      # @!attribute language
      #   ISO 639-1 language of the audio. Defaults to the clone's language; required when
      #   the clone's language is `auto` or unset.
      #
      #   @return [String, nil]
      optional :language, String

      # @!attribute name
      #   Name of the voice sample. Must be unique per organization. Defaults to the
      #   clone's name.
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute ref_text
      #   Optional exact transcript of the clone's stored audio.
      #
      #   @return [String, nil]
      optional :ref_text, String

      # @!method initialize(voice_clone_id:, language: nil, name: nil, ref_text: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::VoiceSampleFromCloneParams} for more details.
      #
      #   @param voice_clone_id [String] UUID of an uploaded voice clone of this organization.
      #
      #   @param language [String] ISO 639-1 language of the audio. Defaults to the clone's language; required when
      #
      #   @param name [String] Name of the voice sample. Must be unique per organization. Defaults to the clone
      #
      #   @param ref_text [String] Optional exact transcript of the clone's stored audio.
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
