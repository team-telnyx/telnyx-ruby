# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::SpeechToText#list_providers
    class SpeechToTextListProvidersParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute provider
      #   Filter to entries for a specific STT provider: a built-in provider, or the name
      #   of a community STT engine your organization can use. The built-in values mirror
      #   the providers advertised across the speech-to-text spec (including `google` and
      #   `telnyx`, which are accepted as WebSocket transcription engines). A provider
      #   that has no models currently registered for any service type, or a name that
      #   matches no engine you can use, returns an empty `data` array rather than an
      #   error.
      #
      #   @return [Symbol, String, Telnyx::Models::SpeechToTextListProvidersParams::Provider, nil]
      optional :provider, union: -> { Telnyx::SpeechToTextListProvidersParams::Provider }

      # @!attribute service_type
      #   Filter to entries that support the given service type. For backward
      #   compatibility with the values that briefly shipped before the product-aligned
      #   rename, the legacy aliases `file_transcription`, `in_call_transcription`, and
      #   `ai_assistant_transcription` are silently accepted and normalized to
      #   `file_based`, `in_call`, and `ai_assistant` respectively. The response always
      #   emits the canonical (post-rename) values.
      #
      #   @return [Symbol, Telnyx::Models::SttServiceType, nil]
      optional :service_type, enum: -> { Telnyx::SttServiceType }

      # @!method initialize(provider: nil, service_type: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::SpeechToTextListProvidersParams} for more details.
      #
      #   @param provider [Symbol, String, Telnyx::Models::SpeechToTextListProvidersParams::Provider] Filter to entries for a specific STT provider: a built-in provider, or the name
      #
      #   @param service_type [Symbol, Telnyx::Models::SttServiceType] Filter to entries that support the given service type. For backward compatibilit
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Filter to entries for a specific STT provider: a built-in provider, or the name
      # of a community STT engine your organization can use. The built-in values mirror
      # the providers advertised across the speech-to-text spec (including `google` and
      # `telnyx`, which are accepted as WebSocket transcription engines). A provider
      # that has no models currently registered for any service type, or a name that
      # matches no engine you can use, returns an empty `data` array rather than an
      # error.
      module Provider
        extend Telnyx::Internal::Type::Union

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::DEEPGRAM }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::SPEECHMATICS }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::ASSEMBLYAI }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::XAI }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::SONIOX }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::PARAKEET }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::HUMAIN }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::RESON8 }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::FISH }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::COHERE }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::AZURE }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::OPENAI }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::GOOGLE }

        variant const: -> { Telnyx::Models::SpeechToTextListProvidersParams::Provider::TELNYX }

        # The registered name of a community STT engine.
        variant String

        # @!method self.variants
        #   @return [Array(Symbol, String)]

        define_sorbet_constant!(:Variants) do
          T.type_alias { T.any(Telnyx::SpeechToTextListProvidersParams::Provider::TaggedSymbol, String) }
        end

        # @!group

        DEEPGRAM = :deepgram
        SPEECHMATICS = :speechmatics
        ASSEMBLYAI = :assemblyai
        XAI = :xai
        SONIOX = :soniox
        PARAKEET = :parakeet
        HUMAIN = :humain
        RESON8 = :reson8
        FISH = :fish
        COHERE = :cohere
        AZURE = :azure
        OPENAI = :openai
        GOOGLE = :google
        TELNYX = :telnyx

        # @!endgroup
      end
    end
  end
end
