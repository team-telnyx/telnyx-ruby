# typed: strong

module Telnyx
  module Models
    class TextToSpeechListVoicesResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::TextToSpeechListVoicesResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig do
        returns(
          T.nilable(
            T::Array[Telnyx::Models::TextToSpeechListVoicesResponse::Voice]
          )
        )
      end
      attr_reader :voices

      sig do
        params(
          voices:
            T::Array[
              Telnyx::Models::TextToSpeechListVoicesResponse::Voice::OrHash
            ]
        ).void
      end
      attr_writer :voices

      # List of available voices.
      sig do
        params(
          voices:
            T::Array[
              Telnyx::Models::TextToSpeechListVoicesResponse::Voice::OrHash
            ]
        ).returns(T.attached_class)
      end
      def self.new(voices: nil)
      end

      sig do
        override.returns(
          {
            voices:
              T::Array[Telnyx::Models::TextToSpeechListVoicesResponse::Voice]
          }
        )
      end
      def to_hash
      end

      class Voice < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::TextToSpeechListVoicesResponse::Voice,
              Telnyx::Internal::AnyHash
            )
          end

        # Voice identifier.
        sig { returns(T.nilable(String)) }
        attr_reader :id

        sig { params(id: String).void }
        attr_writer :id

        # Accent label, e.g. `New Zealand`, `American`, `British`. Omitted when unknown.
        sig { returns(T.nilable(String)) }
        attr_reader :accent

        sig { params(accent: String).void }
        attr_writer :accent

        # Voice gender.
        sig { returns(T.nilable(String)) }
        attr_reader :gender

        sig { params(gender: String).void }
        attr_writer :gender

        # Whether this voice runs on Telnyx-hosted infrastructure (`true`) or is provided
        # by a third-party vendor (`false`).
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :hosted

        sig { params(hosted: T::Boolean).void }
        attr_writer :hosted

        # Language or locale code, e.g. `en`, `en-US`, `en-NZ`, `hi-IN`.
        sig { returns(T.nilable(String)) }
        attr_reader :language

        sig { params(language: String).void }
        attr_writer :language

        # Voice name.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # The TTS provider.
        sig { returns(T.nilable(String)) }
        attr_reader :provider

        sig { params(provider: String).void }
        attr_writer :provider

        # A voice available for text-to-speech synthesis.
        sig do
          params(
            id: String,
            accent: String,
            gender: String,
            hosted: T::Boolean,
            language: String,
            name: String,
            provider: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Voice identifier.
          id: nil,
          # Accent label, e.g. `New Zealand`, `American`, `British`. Omitted when unknown.
          accent: nil,
          # Voice gender.
          gender: nil,
          # Whether this voice runs on Telnyx-hosted infrastructure (`true`) or is provided
          # by a third-party vendor (`false`).
          hosted: nil,
          # Language or locale code, e.g. `en`, `en-US`, `en-NZ`, `hi-IN`.
          language: nil,
          # Voice name.
          name: nil,
          # The TTS provider.
          provider: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              accent: String,
              gender: String,
              hosted: T::Boolean,
              language: String,
              name: String,
              provider: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
