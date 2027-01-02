# typed: strong

module Telnyx
  module Models
    class VoiceSampleFromCloneParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::VoiceSampleFromCloneParams, Telnyx::Internal::AnyHash)
        end

      # UUID of an uploaded voice clone of this organization.
      sig { returns(String) }
      attr_accessor :voice_clone_id

      # ISO 639-1 language of the audio. Defaults to the clone's language; required when
      # the clone's language is `auto` or unset.
      sig { returns(T.nilable(String)) }
      attr_reader :language

      sig { params(language: String).void }
      attr_writer :language

      # Name of the voice sample. Must be unique per organization. Defaults to the
      # clone's name.
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # Optional exact transcript of the clone's stored audio.
      sig { returns(T.nilable(String)) }
      attr_reader :ref_text

      sig { params(ref_text: String).void }
      attr_writer :ref_text

      sig do
        params(
          voice_clone_id: String,
          language: String,
          name: String,
          ref_text: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # UUID of an uploaded voice clone of this organization.
        voice_clone_id:,
        # ISO 639-1 language of the audio. Defaults to the clone's language; required when
        # the clone's language is `auto` or unset.
        language: nil,
        # Name of the voice sample. Must be unique per organization. Defaults to the
        # clone's name.
        name: nil,
        # Optional exact transcript of the clone's stored audio.
        ref_text: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            voice_clone_id: String,
            language: String,
            name: String,
            ref_text: String,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
