# typed: strong

module Telnyx
  module Models
    module Calls
      class DeepgramFluxMultiConfig < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Calls::DeepgramFluxMultiConfig,
              Telnyx::Internal::AnyHash
            )
          end

        sig do
          returns(
            Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionEngine::OrSymbol
          )
        end
        attr_accessor :transcription_engine

        sig do
          returns(
            Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionModel::OrSymbol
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

        # Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux
        # detect the language.
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::OrSymbol
            )
          )
        end
        attr_reader :language

        sig do
          params(
            language: Telnyx::Calls::DeepgramFluxMultiConfig::Language::OrSymbol
          ).void
        end
        attr_writer :language

        # Deepgram Flux multilingual, a conversational speech recognition model with
        # built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and
        # `keywords_boosting` do not apply to Flux.
        sig do
          params(
            transcription_engine:
              Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionEngine::OrSymbol,
            transcription_model:
              Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionModel::OrSymbol,
            interim_results: T::Boolean,
            keyterms: T::Array[String],
            language: Telnyx::Calls::DeepgramFluxMultiConfig::Language::OrSymbol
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
          # Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux
          # detect the language.
          language: nil
        )
        end

        sig do
          override.returns(
            {
              transcription_engine:
                Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionEngine::OrSymbol,
              transcription_model:
                Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionModel::OrSymbol,
              interim_results: T::Boolean,
              keyterms: T::Array[String],
              language:
                Telnyx::Calls::DeepgramFluxMultiConfig::Language::OrSymbol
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
                Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionEngine
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM =
            T.let(
              :Deepgram,
              Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionEngine::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionEngine::TaggedSymbol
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
                Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionModel
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM_FLUX_MULTI =
            T.let(
              :"deepgram/flux-multi",
              Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionModel::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionModel::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux
        # detect the language.
        module Language
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::DeepgramFluxMultiConfig::Language)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          EN =
            T.let(
              :en,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          ES =
            T.let(
              :es,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          FR =
            T.let(
              :fr,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          DE =
            T.let(
              :de,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          HI =
            T.let(
              :hi,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          RU =
            T.let(
              :ru,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          PT =
            T.let(
              :pt,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          JA =
            T.let(
              :ja,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          IT =
            T.let(
              :it,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          NL =
            T.let(
              :nl,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )
          AUTO =
            T.let(
              :auto,
              Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramFluxMultiConfig::Language::TaggedSymbol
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
