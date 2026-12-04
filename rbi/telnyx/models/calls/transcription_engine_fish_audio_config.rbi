# typed: strong

module Telnyx
  module Models
    module Calls
      class TranscriptionEngineFishAudioConfig < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Calls::TranscriptionEngineFishAudioConfig,
              Telnyx::Internal::AnyHash
            )
          end

        # Key terms to boost during recognition, such as product names or acronyms. At
        # most 12 terms of at most 32 bytes each (UTF-8); more terms, or a longer term,
        # return 422.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :keyterms

        sig { params(keyterms: T::Array[String]).void }
        attr_writer :keyterms

        # The language of the audio to be transcribed: `auto` (the default, also applied
        # when `language` is omitted) or one of `ar`, `cs`, `da`, `de`, `el`, `en`, `es`,
        # `fa`, `fi`, `fr`, `hi`, `hu`, `id`, `it`, `ja`, `ko`, `mk`, `ms`, `nl`, `pl`,
        # `pt`, `ro`, `ru`, `sv`, `th`, `tl`, `tr`, `vi`, `zh`. A regional tag is reduced
        # to its base code (`en-US` becomes `en`, `es-ES` becomes `es`), and `fil` or
        # `fil-PH` becomes `tl`. Any other value returns 422. Fish Audio detects the
        # language of each turn and takes no language hint, so a code does not change
        # recognition.
        sig { returns(T.nilable(String)) }
        attr_reader :language

        sig { params(language: String).void }
        attr_writer :language

        # Engine identifier for Fish Audio transcription service
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine::OrSymbol
            )
          )
        end
        attr_reader :transcription_engine

        sig do
          params(
            transcription_engine:
              Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine::OrSymbol
          ).void
        end
        attr_writer :transcription_engine

        # The model to use for transcription. `fish/transcribe-stream-2` is a
        # vendor-hosted streaming model that delivers transcripts per turn of speech.
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel::OrSymbol
            )
          )
        end
        attr_reader :transcription_model

        sig do
          params(
            transcription_model:
              Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel::OrSymbol
          ).void
        end
        attr_writer :transcription_model

        sig do
          params(
            keyterms: T::Array[String],
            language: String,
            transcription_engine:
              Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine::OrSymbol,
            transcription_model:
              Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Key terms to boost during recognition, such as product names or acronyms. At
          # most 12 terms of at most 32 bytes each (UTF-8); more terms, or a longer term,
          # return 422.
          keyterms: nil,
          # The language of the audio to be transcribed: `auto` (the default, also applied
          # when `language` is omitted) or one of `ar`, `cs`, `da`, `de`, `el`, `en`, `es`,
          # `fa`, `fi`, `fr`, `hi`, `hu`, `id`, `it`, `ja`, `ko`, `mk`, `ms`, `nl`, `pl`,
          # `pt`, `ro`, `ru`, `sv`, `th`, `tl`, `tr`, `vi`, `zh`. A regional tag is reduced
          # to its base code (`en-US` becomes `en`, `es-ES` becomes `es`), and `fil` or
          # `fil-PH` becomes `tl`. Any other value returns 422. Fish Audio detects the
          # language of each turn and takes no language hint, so a code does not change
          # recognition.
          language: nil,
          # Engine identifier for Fish Audio transcription service
          transcription_engine: nil,
          # The model to use for transcription. `fish/transcribe-stream-2` is a
          # vendor-hosted streaming model that delivers transcripts per turn of speech.
          transcription_model: nil
        )
        end

        sig do
          override.returns(
            {
              keyterms: T::Array[String],
              language: String,
              transcription_engine:
                Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine::OrSymbol,
              transcription_model:
                Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel::OrSymbol
            }
          )
        end
        def to_hash
        end

        # Engine identifier for Fish Audio transcription service
        module TranscriptionEngine
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FISH_AUDIO =
            T.let(
              :FishAudio,
              Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The model to use for transcription. `fish/transcribe-stream-2` is a
        # vendor-hosted streaming model that delivers transcripts per turn of speech.
        module TranscriptionModel
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FISH_TRANSCRIBE_STREAM_2 =
            T.let(
              :"fish/transcribe-stream-2",
              Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
