# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::VoiceClones#from_sample
    class VoiceCloneFromSampleParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute name
      #   Name for the voice clone. Must not be blank and must be unique per organization
      #   and provider.
      #
      #   @return [String]
      required :name, String

      # @!attribute voice_sample_id
      #   UUID of the voice sample to clone from.
      #
      #   @return [String]
      required :voice_sample_id, String

      # @!attribute gender
      #   Gender of the voice clone.
      #
      #   @return [Symbol, Telnyx::Models::VoiceCloneFromSampleParams::Gender, nil]
      optional :gender, enum: -> { Telnyx::VoiceCloneFromSampleParams::Gender }

      # @!attribute label
      #   Optional custom label describing the voice style.
      #
      #   @return [String, nil]
      optional :label, String

      # @!attribute language
      #   Clone language. Defaults to the voice sample's language, mapped to the model's
      #   language code (for example `en` becomes `en-US` for Resemble `Pro`). A language
      #   the model doesn't support returns `422`.
      #
      #   @return [String, nil]
      optional :language, String

      # @!attribute model_id
      #   Model to clone with. Valid `provider` and `model_id` pairs: `telnyx` with
      #   `Qwen3TTS`, `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble`
      #   with `Pro`, `Turbo`, or `Urdu`. Any other pair returns `422`. Defaults to
      #   `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`; required for
      #   `resemble`.
      #
      #   @return [Symbol, Telnyx::Models::VoiceCloneFromSampleParams::ModelID, nil]
      optional :model_id, enum: -> { Telnyx::VoiceCloneFromSampleParams::ModelID }

      # @!attribute provider
      #   Voice clone provider. Defaults to `telnyx`.
      #
      #   @return [Symbol, Telnyx::Models::VoiceCloneFromSampleParams::Provider, nil]
      optional :provider, enum: -> { Telnyx::VoiceCloneFromSampleParams::Provider }

      # @!attribute ref_text
      #   Exact transcript of this model's cut, overriding the automatic one. Preview the
      #   cut and its transcript with `GET /voice_samples/{id}/reference`. When omitted,
      #   the sample's own `ref_text` is used if the cut keeps the whole sample; otherwise
      #   the cut is transcribed automatically, in US data locality only. Bayan needs a
      #   transcript, so outside US data locality pass `ref_text` unless the sample's own
      #   `ref_text` applies.
      #
      #   @return [String, nil]
      optional :ref_text, String

      # @!method initialize(name:, voice_sample_id:, gender: nil, label: nil, language: nil, model_id: nil, provider: nil, ref_text: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::VoiceCloneFromSampleParams} for more details.
      #
      #   @param name [String] Name for the voice clone. Must not be blank and must be unique per organization
      #
      #   @param voice_sample_id [String] UUID of the voice sample to clone from.
      #
      #   @param gender [Symbol, Telnyx::Models::VoiceCloneFromSampleParams::Gender] Gender of the voice clone.
      #
      #   @param label [String] Optional custom label describing the voice style.
      #
      #   @param language [String] Clone language. Defaults to the voice sample's language, mapped to the model's l
      #
      #   @param model_id [Symbol, Telnyx::Models::VoiceCloneFromSampleParams::ModelID] Model to clone with. Valid `provider` and `model_id` pairs: `telnyx` with `Qwen3
      #
      #   @param provider [Symbol, Telnyx::Models::VoiceCloneFromSampleParams::Provider] Voice clone provider. Defaults to `telnyx`.
      #
      #   @param ref_text [String] Exact transcript of this model's cut, overriding the automatic one. Preview the
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Gender of the voice clone.
      module Gender
        extend Telnyx::Internal::Type::Enum

        MALE = :male
        FEMALE = :female
        NEUTRAL = :neutral

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Model to clone with. Valid `provider` and `model_id` pairs: `telnyx` with
      # `Qwen3TTS`, `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble`
      # with `Pro`, `Turbo`, or `Urdu`. Any other pair returns `422`. Defaults to
      # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`; required for
      # `resemble`.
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

      # Voice clone provider. Defaults to `telnyx`.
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
