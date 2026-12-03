# typed: strong

module Telnyx
  module Models
    module Calls
      class DeepgramNova3MedicalConfig < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Calls::DeepgramNova3MedicalConfig,
              Telnyx::Internal::AnyHash
            )
          end

        sig do
          returns(
            Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionEngine::OrSymbol
          )
        end
        attr_accessor :transcription_engine

        sig do
          returns(
            Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionModel::OrSymbol
          )
        end
        attr_accessor :transcription_model

        # Whether to send also interim results. If set to false, only final results will
        # be sent.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :interim_results

        sig { params(interim_results: T::Boolean).void }
        attr_writer :interim_results

        # Keyterm prompting. Up to 100 domain-specific terms or brand names to bias
        # recognition toward. Supported on Nova-3 and Flux models (`deepgram/nova-3`,
        # `deepgram/nova-3-medical`, `deepgram/flux`, `deepgram/flux-multi`); use `hints`
        # on Nova-2.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :keyterms

        sig { params(keyterms: T::Array[String]).void }
        attr_writer :keyterms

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

        # Deepgram Nova-3 medical model, tuned for medical vocabulary. English only.
        sig do
          params(
            transcription_engine:
              Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionEngine::OrSymbol,
            transcription_model:
              Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionModel::OrSymbol,
            interim_results: T::Boolean,
            keyterms: T::Array[String],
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
          # Whether to send also interim results. If set to false, only final results will
          # be sent.
          interim_results: nil,
          # Keyterm prompting. Up to 100 domain-specific terms or brand names to bias
          # recognition toward. Supported on Nova-3 and Flux models (`deepgram/nova-3`,
          # `deepgram/nova-3-medical`, `deepgram/flux`, `deepgram/flux-multi`); use `hints`
          # on Nova-2.
          keyterms: nil,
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
                Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionEngine::OrSymbol,
              transcription_model:
                Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionModel::OrSymbol,
              interim_results: T::Boolean,
              keyterms: T::Array[String],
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
                Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionEngine
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM =
            T.let(
              :Deepgram,
              Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionEngine::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionEngine::TaggedSymbol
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
                Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionModel
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM_NOVA_3_MEDICAL =
            T.let(
              :"deepgram/nova-3-medical",
              Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionModel::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramNova3MedicalConfig::TranscriptionModel::TaggedSymbol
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
