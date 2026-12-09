# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::TextToSpeech#list_voices
    class TextToSpeechListVoicesResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute voices
      #
      #   @return [Array<Telnyx::Models::TextToSpeechListVoicesResponse::Voice>, nil]
      optional :voices,
               -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::TextToSpeechListVoicesResponse::Voice] }

      # @!method initialize(voices: nil)
      #   List of available voices.
      #
      #   @param voices [Array<Telnyx::Models::TextToSpeechListVoicesResponse::Voice>]

      class Voice < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   Voice identifier.
        #
        #   @return [String, nil]
        optional :id, String

        # @!attribute accent
        #   Accent label, e.g. `New Zealand`, `American`, `British`. Omitted when unknown.
        #
        #   @return [String, nil]
        optional :accent, String

        # @!attribute gender
        #   Voice gender.
        #
        #   @return [String, nil]
        optional :gender, String

        # @!attribute hosted
        #   Whether this voice runs on Telnyx-hosted infrastructure (`true`) or is provided
        #   by a third-party vendor (`false`).
        #
        #   @return [Boolean, nil]
        optional :hosted, Telnyx::Internal::Type::Boolean

        # @!attribute language
        #   Language or locale code, e.g. `en`, `en-US`, `en-NZ`, `hi-IN`.
        #
        #   @return [String, nil]
        optional :language, String

        # @!attribute name
        #   Voice name.
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute provider
        #   The TTS provider.
        #
        #   @return [String, nil]
        optional :provider, String

        # @!method initialize(id: nil, accent: nil, gender: nil, hosted: nil, language: nil, name: nil, provider: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::TextToSpeechListVoicesResponse::Voice} for more details.
        #
        #   A voice available for text-to-speech synthesis.
        #
        #   @param id [String] Voice identifier.
        #
        #   @param accent [String] Accent label, e.g. `New Zealand`, `American`, `British`. Omitted when unknown.
        #
        #   @param gender [String] Voice gender.
        #
        #   @param hosted [Boolean] Whether this voice runs on Telnyx-hosted infrastructure (`true`) or is provided
        #
        #   @param language [String] Language or locale code, e.g. `en`, `en-US`, `en-NZ`, `hi-IN`.
        #
        #   @param name [String] Voice name.
        #
        #   @param provider [String] The TTS provider.
      end
    end
  end
end
