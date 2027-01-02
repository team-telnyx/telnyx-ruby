# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::VoiceSamples#retrieve_reference
    class VoiceSampleRetrieveReferenceParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute language
      #   Clone language to check against the target model, as on
      #   `POST /voice_clones/from_sample`. Defaults to the voice sample's language,
      #   mapped to the model's language code. A language the model doesn't support
      #   returns `422` with `source.pointer` `/language`. On `/audio`, ignored without
      #   `model_id`.
      #
      #   @return [String, nil]
      optional :language, String

      # @!attribute model_id
      #   Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`,
      #   `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble` with `Pro`,
      #   `Turbo`, or `Urdu`. Any other pair returns `422`. On `/reference`, defaults to
      #   `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`. On `/audio`, omit
      #   it to download the full stored recording.
      #
      #   @return [Symbol, Telnyx::Models::VoiceSampleRetrieveReferenceParams::ModelID, nil]
      optional :model_id, enum: -> { Telnyx::VoiceSampleRetrieveReferenceParams::ModelID }

      # @!attribute provider
      #   Provider of the target model. Defaults to `telnyx`.
      #
      #   @return [Symbol, Telnyx::Models::VoiceSampleRetrieveReferenceParams::Provider, nil]
      optional :provider, enum: -> { Telnyx::VoiceSampleRetrieveReferenceParams::Provider }

      # @!method initialize(id:, language: nil, model_id: nil, provider: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::VoiceSampleRetrieveReferenceParams} for more details.
      #
      #   @param id [String]
      #
      #   @param language [String] Clone language to check against the target model, as on `POST /voice_clones/from
      #
      #   @param model_id [Symbol, Telnyx::Models::VoiceSampleRetrieveReferenceParams::ModelID] Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`, `Ultr
      #
      #   @param provider [Symbol, Telnyx::Models::VoiceSampleRetrieveReferenceParams::Provider] Provider of the target model. Defaults to `telnyx`.
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`,
      # `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble` with `Pro`,
      # `Turbo`, or `Urdu`. Any other pair returns `422`. On `/reference`, defaults to
      # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`. On `/audio`, omit
      # it to download the full stored recording.
      module ModelID
        extend Telnyx::Internal::Type::Enum

        QWEN3_TTS = :Qwen3TTS
        ULTRA = :Ultra
        BAYAN = :Bayan
        SPEECH_2_8_TURBO = :"speech-2.8-turbo"
        PRO = :Pro
        TURBO = :Turbo
        URDU = :Urdu

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Provider of the target model. Defaults to `telnyx`.
      module Provider
        extend Telnyx::Internal::Type::Enum

        TELNYX = :telnyx
        MINIMAX = :minimax
        RESEMBLE = :resemble

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
