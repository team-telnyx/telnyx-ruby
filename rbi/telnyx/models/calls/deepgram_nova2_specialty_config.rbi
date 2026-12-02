# typed: strong

module Telnyx
  module Models
    module Calls
      class DeepgramNova2SpecialtyConfig < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Calls::DeepgramNova2SpecialtyConfig,
              Telnyx::Internal::AnyHash
            )
          end

        sig do
          returns(
            Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionEngine::OrSymbol
          )
        end
        attr_accessor :transcription_engine

        sig do
          returns(
            Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel::OrSymbol
          )
        end
        attr_accessor :transcription_model

        # Nova-2 keyword biasing without intensifiers. Up to 100 terms to bias recognition
        # toward. For weighted biasing, use `keywords_boosting` instead. Supported on
        # Nova-2 models only (`deepgram/nova-2`, `deepgram/nova-2-medical`,
        # `deepgram/nova-2-phonecall`); use `keyterms` on Nova-3 and Flux.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :hints

        sig { params(hints: T::Array[String]).void }
        attr_writer :hints

        # Whether to send also interim results. If set to false, only final results will
        # be sent.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :interim_results

        sig { params(interim_results: T::Boolean).void }
        attr_writer :interim_results

        # Keywords and their respective intensifiers (boosting values) to improve
        # transcription accuracy for specific words or phrases. The intensifier should be
        # a numeric value. Example: `{"snuffleupagus": 5, "systrom": 2, "krieger": 1}`.
        sig { returns(T.nilable(T::Hash[Symbol, Float])) }
        attr_reader :keywords_boosting

        sig { params(keywords_boosting: T::Hash[Symbol, Float]).void }
        attr_writer :keywords_boosting

        # Language to transcribe. Deepgram's medical and phonecall models support English
        # only.
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol
            )
          )
        end
        attr_reader :language

        sig do
          params(
            language:
              Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol
          ).void
        end
        attr_writer :language

        # Enable Deepgram's smart formatting (capitalization, punctuation, and digit
        # normalization). Note: Telnyx defaults this to `true`, overriding Deepgram's
        # underlying default of `false` — omit the field to get a smart-formatted
        # transcript, or set it to `false` to receive the raw lowercase transcript without
        # punctuation.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :smart_format

        sig { params(smart_format: T::Boolean).void }
        attr_writer :smart_format

        # Number of milliseconds of silence to consider an utterance ended. Ranges from 0
        # to 5000 ms.
        sig { returns(T.nilable(Integer)) }
        attr_reader :utterance_end_ms

        sig { params(utterance_end_ms: Integer).void }
        attr_writer :utterance_end_ms

        # Deepgram Nova-2 specialty models: `deepgram/nova-2-medical` (medical vocabulary)
        # and `deepgram/nova-2-phonecall` (low-bandwidth phone audio). English only.
        sig do
          params(
            transcription_engine:
              Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionEngine::OrSymbol,
            transcription_model:
              Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel::OrSymbol,
            hints: T::Array[String],
            interim_results: T::Boolean,
            keywords_boosting: T::Hash[Symbol, Float],
            language:
              Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol,
            smart_format: T::Boolean,
            utterance_end_ms: Integer
          ).returns(T.attached_class)
        end
        def self.new(
          transcription_engine:,
          transcription_model:,
          # Nova-2 keyword biasing without intensifiers. Up to 100 terms to bias recognition
          # toward. For weighted biasing, use `keywords_boosting` instead. Supported on
          # Nova-2 models only (`deepgram/nova-2`, `deepgram/nova-2-medical`,
          # `deepgram/nova-2-phonecall`); use `keyterms` on Nova-3 and Flux.
          hints: nil,
          # Whether to send also interim results. If set to false, only final results will
          # be sent.
          interim_results: nil,
          # Keywords and their respective intensifiers (boosting values) to improve
          # transcription accuracy for specific words or phrases. The intensifier should be
          # a numeric value. Example: `{"snuffleupagus": 5, "systrom": 2, "krieger": 1}`.
          keywords_boosting: nil,
          # Language to transcribe. Deepgram's medical and phonecall models support English
          # only.
          language: nil,
          # Enable Deepgram's smart formatting (capitalization, punctuation, and digit
          # normalization). Note: Telnyx defaults this to `true`, overriding Deepgram's
          # underlying default of `false` — omit the field to get a smart-formatted
          # transcript, or set it to `false` to receive the raw lowercase transcript without
          # punctuation.
          smart_format: nil,
          # Number of milliseconds of silence to consider an utterance ended. Ranges from 0
          # to 5000 ms.
          utterance_end_ms: nil
        )
        end

        sig do
          override.returns(
            {
              transcription_engine:
                Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionEngine::OrSymbol,
              transcription_model:
                Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel::OrSymbol,
              hints: T::Array[String],
              interim_results: T::Boolean,
              keywords_boosting: T::Hash[Symbol, Float],
              language:
                Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol,
              smart_format: T::Boolean,
              utterance_end_ms: Integer
            }
          )
        end
        def to_hash
        end

        module TranscriptionEngine
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionEngine
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM =
            T.let(
              :Deepgram,
              Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionEngine::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionEngine::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        module TranscriptionModel
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM_NOVA_2_MEDICAL =
            T.let(
              :"deepgram/nova-2-medical",
              Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel::TaggedSymbol
            )
          DEEPGRAM_NOVA_2_PHONECALL =
            T.let(
              :"deepgram/nova-2-phonecall",
              Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel::TaggedSymbol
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
