# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      class TranscriptionEngineCommunityConfig < Telnyx::Internal::Type::BaseModel
        # @!attribute api_key_ref
        #   The identifier of the
        #   [integration secret](/api-reference/integration-secrets/create-a-secret) in your
        #   organization that holds the key the engine expects. The engine is called with
        #   your own key: Telnyx holds none for it.
        #
        #   @return [String]
        required :api_key_ref, String

        # @!attribute interim_results
        #   Whether to send interim (non-final) transcription results in addition to final
        #   ones.
        #
        #   @return [Boolean, nil]
        optional :interim_results, Telnyx::Internal::Type::Boolean

        # @!attribute language
        #   The language of the audio to be transcribed. Unlike the built-in engines, this
        #   isn't checked against a fixed list: it is passed through to the registered
        #   engine, which accepts the languages its selected model lists. `auto` resolves to
        #   that model's language when it lists only one.
        #
        #   @return [String, nil]
        optional :language, String

        # @!attribute transcription_model
        #   One of the community engine's own models, as listed in its `models`. Without it,
        #   the engine's default model is used.
        #
        #   @return [String, nil]
        optional :transcription_model, String

        # @!method initialize(api_key_ref:, interim_results: nil, language: nil, transcription_model: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Calls::TranscriptionEngineCommunityConfig} for more details.
        #
        #   Settings for a community STT engine, used with the engine's name in
        #   `transcription_engine` (any name that is not a built-in engine). See
        #   [Community STT engines](/docs/voice/stt/community-engines).
        #
        #   @param api_key_ref [String] The identifier of the [integration secret](/api-reference/integration-secrets/cr
        #
        #   @param interim_results [Boolean] Whether to send interim (non-final) transcription results in addition to final o
        #
        #   @param language [String] The language of the audio to be transcribed. Unlike the built-in engines, this i
        #
        #   @param transcription_model [String] One of the community engine's own models, as listed in its `models`. Without it,
      end
    end
  end
end
