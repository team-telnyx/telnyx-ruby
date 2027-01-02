# typed: strong

module Telnyx
  module Models
    class VoiceSampleRetrieveReferenceResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::VoiceSampleRetrieveReferenceResponse,
            Telnyx::Internal::AnyHash
          )
        end

      # The exact reference audio and transcript a voice clone with this model would
      # use.
      sig do
        returns(
          T.nilable(Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data)
        )
      end
      attr_reader :data

      sig do
        params(
          data:
            Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::OrHash
        ).void
      end
      attr_writer :data

      # Response envelope for a voice sample reference preview.
      sig do
        params(
          data:
            Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The exact reference audio and transcript a voice clone with this model would
        # use.
        data: nil
      )
      end

      sig do
        override.returns(
          { data: Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # Duration of the cut in seconds.
        sig { returns(T.nilable(Float)) }
        attr_reader :duration_s

        sig { params(duration_s: Float).void }
        attr_writer :duration_s

        # Target model.
        sig { returns(T.nilable(String)) }
        attr_reader :model_id

        sig { params(model_id: String).void }
        attr_writer :model_id

        # Provider of the target model.
        sig { returns(T.nilable(String)) }
        attr_reader :provider

        sig { params(provider: String).void }
        attr_writer :provider

        # Identifies the resource type.
        sig do
          returns(
            T.nilable(
              Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType::TaggedSymbol
            )
          )
        end
        attr_reader :record_type

        sig do
          params(
            record_type:
              Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType::OrSymbol
          ).void
        end
        attr_writer :record_type

        # Transcript the clone would use: the sample's own `ref_text` when the cut keeps
        # the whole sample, otherwise an automatic transcript of the cut. Empty for models
        # that do not use a transcript, or when automatic transcription is needed but
        # unavailable in this region.
        sig { returns(T.nilable(String)) }
        attr_reader :ref_text

        sig { params(ref_text: String).void }
        attr_writer :ref_text

        # UUID of the voice sample.
        sig { returns(T.nilable(String)) }
        attr_reader :voice_sample_id

        sig { params(voice_sample_id: String).void }
        attr_writer :voice_sample_id

        # The exact reference audio and transcript a voice clone with this model would
        # use.
        sig do
          params(
            duration_s: Float,
            model_id: String,
            provider: String,
            record_type:
              Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType::OrSymbol,
            ref_text: String,
            voice_sample_id: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Duration of the cut in seconds.
          duration_s: nil,
          # Target model.
          model_id: nil,
          # Provider of the target model.
          provider: nil,
          # Identifies the resource type.
          record_type: nil,
          # Transcript the clone would use: the sample's own `ref_text` when the cut keeps
          # the whole sample, otherwise an automatic transcript of the cut. Empty for models
          # that do not use a transcript, or when automatic transcription is needed but
          # unavailable in this region.
          ref_text: nil,
          # UUID of the voice sample.
          voice_sample_id: nil
        )
        end

        sig do
          override.returns(
            {
              duration_s: Float,
              model_id: String,
              provider: String,
              record_type:
                Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType::TaggedSymbol,
              ref_text: String,
              voice_sample_id: String
            }
          )
        end
        def to_hash
        end

        # Identifies the resource type.
        module RecordType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          VOICE_SAMPLE_REFERENCE =
            T.let(
              :voice_sample_reference,
              Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType::TaggedSymbol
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
