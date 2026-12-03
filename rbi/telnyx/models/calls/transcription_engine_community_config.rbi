# typed: strong

module Telnyx
  module Models
    module Calls
      class TranscriptionEngineCommunityConfig < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Calls::TranscriptionEngineCommunityConfig,
              Telnyx::Internal::AnyHash
            )
          end

        # The identifier of the
        # [integration secret](/api-reference/integration-secrets/create-a-secret) in your
        # organization that holds the key the engine expects. The engine is called with
        # your own key: Telnyx holds none for it.
        sig { returns(String) }
        attr_accessor :api_key_ref

        # Whether to send interim (non-final) transcription results in addition to final
        # ones.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :interim_results

        sig { params(interim_results: T::Boolean).void }
        attr_writer :interim_results

        # The language of the audio to be transcribed. Unlike the built-in engines, this
        # isn't checked against a fixed list: it is passed through to the registered
        # engine, which accepts the languages its selected model lists. `auto` resolves to
        # that model's language when it lists only one.
        sig { returns(T.nilable(String)) }
        attr_reader :language

        sig { params(language: String).void }
        attr_writer :language

        # One of the community engine's own models, as listed in its `models`. Without it,
        # the engine's default model is used.
        sig { returns(T.nilable(String)) }
        attr_reader :transcription_model

        sig { params(transcription_model: String).void }
        attr_writer :transcription_model

        # Settings for a community STT engine, used with the engine's name in
        # `transcription_engine` (any name that is not a built-in engine). See
        # [Community STT engines](/docs/voice/stt/community-engines).
        sig do
          params(
            api_key_ref: String,
            interim_results: T::Boolean,
            language: String,
            transcription_model: String
          ).returns(T.attached_class)
        end
        def self.new(
          # The identifier of the
          # [integration secret](/api-reference/integration-secrets/create-a-secret) in your
          # organization that holds the key the engine expects. The engine is called with
          # your own key: Telnyx holds none for it.
          api_key_ref:,
          # Whether to send interim (non-final) transcription results in addition to final
          # ones.
          interim_results: nil,
          # The language of the audio to be transcribed. Unlike the built-in engines, this
          # isn't checked against a fixed list: it is passed through to the registered
          # engine, which accepts the languages its selected model lists. `auto` resolves to
          # that model's language when it lists only one.
          language: nil,
          # One of the community engine's own models, as listed in its `models`. Without it,
          # the engine's default model is used.
          transcription_model: nil
        )
        end

        sig do
          override.returns(
            {
              api_key_ref: String,
              interim_results: T::Boolean,
              language: String,
              transcription_model: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
