# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      # Deepgram Nova-2 specialty models: `deepgram/nova-2-medical` (medical vocabulary)
      # and `deepgram/nova-2-phonecall` (low-bandwidth phone audio). English only.
      module TranscriptionEngineDeepgramConfig
        extend Telnyx::Internal::Type::Union

        discriminator :transcription_model

        variant :"deepgram/nova-2", -> { Telnyx::Calls::DeepgramNova2Config }

        variant :"deepgram/nova-3", -> { Telnyx::Calls::DeepgramNova3Config }

        # Deepgram Nova-3 medical model, tuned for medical vocabulary. English only.
        variant :"deepgram/nova-3-medical", -> { Telnyx::Calls::DeepgramNova3MedicalConfig }

        # Deepgram Flux (English), a conversational speech recognition model with built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and `keywords_boosting` do not apply to Flux.
        variant :"deepgram/flux", -> { Telnyx::Calls::DeepgramFluxConfig }

        # Deepgram Flux multilingual, a conversational speech recognition model with built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and `keywords_boosting` do not apply to Flux.
        variant :"deepgram/flux-multi", -> { Telnyx::Calls::DeepgramFluxMultiConfig }

        # Deepgram Nova-2 specialty models: `deepgram/nova-2-medical` (medical vocabulary) and `deepgram/nova-2-phonecall` (low-bandwidth phone audio). English only.
        variant -> { Telnyx::Calls::DeepgramNova2SpecialtyConfig }

        # @!method self.variants
        #   @return [Array(Telnyx::Models::Calls::DeepgramNova2Config, Telnyx::Models::Calls::DeepgramNova3Config, Telnyx::Models::Calls::DeepgramNova3MedicalConfig, Telnyx::Models::Calls::DeepgramFluxConfig, Telnyx::Models::Calls::DeepgramFluxMultiConfig, Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig)]
      end
    end
  end
end
