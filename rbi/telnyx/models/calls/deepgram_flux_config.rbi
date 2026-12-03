# typed: strong

module Telnyx
  module Models
    module Calls
      class DeepgramFluxConfig < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Calls::DeepgramFluxConfig, Telnyx::Internal::AnyHash)
          end

        sig do
          returns(
            Telnyx::Calls::DeepgramFluxConfig::TranscriptionEngine::OrSymbol
          )
        end
        attr_accessor :transcription_engine

        sig do
          returns(
            Telnyx::Calls::DeepgramFluxConfig::TranscriptionModel::OrSymbol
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

        # Language to transcribe. `deepgram/flux` supports English only.
        sig do
          returns(
            T.nilable(Telnyx::Calls::DeepgramFluxConfig::Language::OrSymbol)
          )
        end
        attr_reader :language

        sig do
          params(
            language: Telnyx::Calls::DeepgramFluxConfig::Language::OrSymbol
          ).void
        end
        attr_writer :language

        # Deepgram Flux (English), a conversational speech recognition model with built-in
        # end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and
        # `keywords_boosting` do not apply to Flux.
        sig do
          params(
            transcription_engine:
              Telnyx::Calls::DeepgramFluxConfig::TranscriptionEngine::OrSymbol,
            transcription_model:
              Telnyx::Calls::DeepgramFluxConfig::TranscriptionModel::OrSymbol,
            interim_results: T::Boolean,
            keyterms: T::Array[String],
            language: Telnyx::Calls::DeepgramFluxConfig::Language::OrSymbol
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
          # Language to transcribe. `deepgram/flux` supports English only.
          language: nil
        )
        end

        sig do
          override.returns(
            {
              transcription_engine:
                Telnyx::Calls::DeepgramFluxConfig::TranscriptionEngine::OrSymbol,
              transcription_model:
                Telnyx::Calls::DeepgramFluxConfig::TranscriptionModel::OrSymbol,
              interim_results: T::Boolean,
              keyterms: T::Array[String],
              language: Telnyx::Calls::DeepgramFluxConfig::Language::OrSymbol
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
                Telnyx::Calls::DeepgramFluxConfig::TranscriptionEngine
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM =
            T.let(
              :Deepgram,
              Telnyx::Calls::DeepgramFluxConfig::TranscriptionEngine::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramFluxConfig::TranscriptionEngine::TaggedSymbol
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
                Telnyx::Calls::DeepgramFluxConfig::TranscriptionModel
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM_FLUX =
            T.let(
              :"deepgram/flux",
              Telnyx::Calls::DeepgramFluxConfig::TranscriptionModel::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramFluxConfig::TranscriptionModel::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Language to transcribe. `deepgram/flux` supports English only.
        module Language
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::DeepgramFluxConfig::Language)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          EN =
            T.let(
              :en,
              Telnyx::Calls::DeepgramFluxConfig::Language::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::DeepgramFluxConfig::Language::TaggedSymbol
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
