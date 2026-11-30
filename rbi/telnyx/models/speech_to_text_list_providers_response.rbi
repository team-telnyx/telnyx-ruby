# typed: strong

module Telnyx
  module Models
    class SpeechToTextListProvidersResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::SpeechToTextListProvidersResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig do
        returns(
          T::Array[Telnyx::Models::SpeechToTextListProvidersResponse::Data]
        )
      end
      attr_accessor :data

      sig { returns(Telnyx::Models::SpeechToTextListProvidersResponse::Meta) }
      attr_reader :meta

      sig do
        params(
          meta: Telnyx::Models::SpeechToTextListProvidersResponse::Meta::OrHash
        ).void
      end
      attr_writer :meta

      # List of supported STT providers and models.
      sig do
        params(
          data:
            T::Array[
              Telnyx::Models::SpeechToTextListProvidersResponse::Data::OrHash
            ],
          meta: Telnyx::Models::SpeechToTextListProvidersResponse::Meta::OrHash
        ).returns(T.attached_class)
      end
      def self.new(data:, meta:)
      end

      sig do
        override.returns(
          {
            data:
              T::Array[Telnyx::Models::SpeechToTextListProvidersResponse::Data],
            meta: Telnyx::Models::SpeechToTextListProvidersResponse::Meta
          }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::SpeechToTextListProvidersResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # Whether this entry is a community STT engine (`true`), registered by a Telnyx
        # customer, rather than a built-in provider (`false`). Your organization's own
        # engines are listed in every status they can be used in, drafts included.
        sig { returns(T::Boolean) }
        attr_accessor :community

        # Whether this model runs on Telnyx-hosted infrastructure (`true`) or is provided
        # by a third-party vendor or a community engine (`false`).
        sig { returns(T::Boolean) }
        attr_accessor :hosted

        # Provider-scoped model name, `<provider>/<model>`. For a community engine,
        # `<engine>/<model>`.
        sig { returns(String) }
        attr_accessor :model

        # STT provider name: a built-in provider, or a community engine's registered name.
        sig { returns(String) }
        attr_accessor :provider

        # Service surfaces this (provider, model) supports. When the request filters by
        # `service_type`, only the matching nested entry is returned for each matching
        # model.
        sig do
          returns(
            T::Array[
              Telnyx::Models::SpeechToTextListProvidersResponse::Data::ServiceType
            ]
          )
        end
        attr_accessor :service_types

        # A (provider, model) tuple along with the service surfaces it supports. Each
        # entry in `service_types` describes one surface and the languages accepted on it.
        sig do
          params(
            community: T::Boolean,
            hosted: T::Boolean,
            model: String,
            provider: String,
            service_types:
              T::Array[
                Telnyx::Models::SpeechToTextListProvidersResponse::Data::ServiceType::OrHash
              ]
          ).returns(T.attached_class)
        end
        def self.new(
          # Whether this entry is a community STT engine (`true`), registered by a Telnyx
          # customer, rather than a built-in provider (`false`). Your organization's own
          # engines are listed in every status they can be used in, drafts included.
          community:,
          # Whether this model runs on Telnyx-hosted infrastructure (`true`) or is provided
          # by a third-party vendor or a community engine (`false`).
          hosted:,
          # Provider-scoped model name, `<provider>/<model>`. For a community engine,
          # `<engine>/<model>`.
          model:,
          # STT provider name: a built-in provider, or a community engine's registered name.
          provider:,
          # Service surfaces this (provider, model) supports. When the request filters by
          # `service_type`, only the matching nested entry is returned for each matching
          # model.
          service_types:
        )
        end

        sig do
          override.returns(
            {
              community: T::Boolean,
              hosted: T::Boolean,
              model: String,
              provider: String,
              service_types:
                T::Array[
                  Telnyx::Models::SpeechToTextListProvidersResponse::Data::ServiceType
                ]
            }
          )
        end
        def to_hash
        end

        class ServiceType < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::SpeechToTextListProvidersResponse::Data::ServiceType,
                Telnyx::Internal::AnyHash
              )
            end

          # Languages accepted on this service surface, in the provider's native code
          # format. `auto` indicates the provider performs language detection. For a
          # community engine's model that lists no languages, the array is empty: the engine
          # accepts any language code.
          sig { returns(T::Array[String]) }
          attr_accessor :languages

          # Service surface a model is available on. `ai_assistant` is the STT surface
          # configured via Call Control voice-assistant transcription; it covers both
          # live-streaming and non-streaming/batch models (matching the
          # `TranscriptionConfig.model` enum on `call-control` voice assistants).
          sig { returns(Telnyx::SttServiceType::TaggedSymbol) }
          attr_accessor :type

          # A supported service surface for a given (provider, model), along with the
          # language codes accepted on that surface. Language support can differ per surface
          # — for example, a model may accept a narrower language set for streaming than for
          # file transcription.
          sig do
            params(
              languages: T::Array[String],
              type: Telnyx::SttServiceType::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Languages accepted on this service surface, in the provider's native code
            # format. `auto` indicates the provider performs language detection. For a
            # community engine's model that lists no languages, the array is empty: the engine
            # accepts any language code.
            languages:,
            # Service surface a model is available on. `ai_assistant` is the STT surface
            # configured via Call Control voice-assistant transcription; it covers both
            # live-streaming and non-streaming/batch models (matching the
            # `TranscriptionConfig.model` enum on `call-control` voice assistants).
            type:
          )
          end

          sig do
            override.returns(
              {
                languages: T::Array[String],
                type: Telnyx::SttServiceType::TaggedSymbol
              }
            )
          end
          def to_hash
          end
        end
      end

      class Meta < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::SpeechToTextListProvidersResponse::Meta,
              Telnyx::Internal::AnyHash
            )
          end

        # Total number of entries returned.
        sig { returns(Integer) }
        attr_accessor :total

        sig { params(total: Integer).returns(T.attached_class) }
        def self.new(
          # Total number of entries returned.
          total:
        )
        end

        sig { override.returns({ total: Integer }) }
        def to_hash
        end
      end
    end
  end
end
