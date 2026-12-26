# typed: strong

module Telnyx
  module Models
    class VoiceCloneListParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::VoiceCloneListParams, Telnyx::Internal::AnyHash)
        end

      # When `true`, only voice clones that `POST /voice_samples/from_clone` accepts:
      # uploaded clones with their own stored audio that do not back a voice sample yet.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :filter_importable

      sig { params(filter_importable: T::Boolean).void }
      attr_writer :filter_importable

      # Filter by TTS model. Case-insensitive.
      sig do
        returns(
          T.nilable(Telnyx::VoiceCloneListParams::FilterModelID::OrSymbol)
        )
      end
      attr_reader :filter_model_id

      sig do
        params(
          filter_model_id: Telnyx::VoiceCloneListParams::FilterModelID::OrSymbol
        ).void
      end
      attr_writer :filter_model_id

      # Case-insensitive substring filter on the name field.
      sig { returns(T.nilable(String)) }
      attr_reader :filter_name

      sig { params(filter_name: String).void }
      attr_writer :filter_name

      # Filter by voice synthesis provider. Case-insensitive.
      sig do
        returns(
          T.nilable(Telnyx::VoiceCloneListParams::FilterProvider::OrSymbol)
        )
      end
      attr_reader :filter_provider

      sig do
        params(
          filter_provider:
            Telnyx::VoiceCloneListParams::FilterProvider::OrSymbol
        ).void
      end
      attr_writer :filter_provider

      # Only voice clones created from, or turned into, this voice sample. A malformed
      # ID returns an empty list.
      sig { returns(T.nilable(String)) }
      attr_reader :filter_voice_sample_id

      sig { params(filter_voice_sample_id: String).void }
      attr_writer :filter_voice_sample_id

      # Page number for pagination (1-based).
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_number

      sig { params(page_number: Integer).void }
      attr_writer :page_number

      # Number of results per page.
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      # Sort order. Prefix with `-` for descending. Defaults to `-created_at`.
      sig { returns(T.nilable(Telnyx::VoiceCloneListParams::Sort::OrSymbol)) }
      attr_reader :sort

      sig { params(sort: Telnyx::VoiceCloneListParams::Sort::OrSymbol).void }
      attr_writer :sort

      sig do
        params(
          filter_importable: T::Boolean,
          filter_model_id:
            Telnyx::VoiceCloneListParams::FilterModelID::OrSymbol,
          filter_name: String,
          filter_provider:
            Telnyx::VoiceCloneListParams::FilterProvider::OrSymbol,
          filter_voice_sample_id: String,
          page_number: Integer,
          page_size: Integer,
          sort: Telnyx::VoiceCloneListParams::Sort::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # When `true`, only voice clones that `POST /voice_samples/from_clone` accepts:
        # uploaded clones with their own stored audio that do not back a voice sample yet.
        filter_importable: nil,
        # Filter by TTS model. Case-insensitive.
        filter_model_id: nil,
        # Case-insensitive substring filter on the name field.
        filter_name: nil,
        # Filter by voice synthesis provider. Case-insensitive.
        filter_provider: nil,
        # Only voice clones created from, or turned into, this voice sample. A malformed
        # ID returns an empty list.
        filter_voice_sample_id: nil,
        # Page number for pagination (1-based).
        page_number: nil,
        # Number of results per page.
        page_size: nil,
        # Sort order. Prefix with `-` for descending. Defaults to `-created_at`.
        sort: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            filter_importable: T::Boolean,
            filter_model_id:
              Telnyx::VoiceCloneListParams::FilterModelID::OrSymbol,
            filter_name: String,
            filter_provider:
              Telnyx::VoiceCloneListParams::FilterProvider::OrSymbol,
            filter_voice_sample_id: String,
            page_number: Integer,
            page_size: Integer,
            sort: Telnyx::VoiceCloneListParams::Sort::OrSymbol,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Filter by TTS model. Case-insensitive.
      module FilterModelID
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::VoiceCloneListParams::FilterModelID)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        QWEN3_TTS =
          T.let(
            :Qwen3TTS,
            Telnyx::VoiceCloneListParams::FilterModelID::TaggedSymbol
          )
        ULTRA =
          T.let(
            :Ultra,
            Telnyx::VoiceCloneListParams::FilterModelID::TaggedSymbol
          )
        BAYAN =
          T.let(
            :Bayan,
            Telnyx::VoiceCloneListParams::FilterModelID::TaggedSymbol
          )
        SPEECH_2_8_TURBO =
          T.let(
            :"speech-2.8-turbo",
            Telnyx::VoiceCloneListParams::FilterModelID::TaggedSymbol
          )
        PRO =
          T.let(:Pro, Telnyx::VoiceCloneListParams::FilterModelID::TaggedSymbol)
        TURBO =
          T.let(
            :Turbo,
            Telnyx::VoiceCloneListParams::FilterModelID::TaggedSymbol
          )
        URDU =
          T.let(
            :Urdu,
            Telnyx::VoiceCloneListParams::FilterModelID::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::VoiceCloneListParams::FilterModelID::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Filter by voice synthesis provider. Case-insensitive.
      module FilterProvider
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::VoiceCloneListParams::FilterProvider)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TELNYX =
          T.let(
            :telnyx,
            Telnyx::VoiceCloneListParams::FilterProvider::TaggedSymbol
          )
        MINIMAX =
          T.let(
            :minimax,
            Telnyx::VoiceCloneListParams::FilterProvider::TaggedSymbol
          )
        RESEMBLE =
          T.let(
            :resemble,
            Telnyx::VoiceCloneListParams::FilterProvider::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::VoiceCloneListParams::FilterProvider::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Sort order. Prefix with `-` for descending. Defaults to `-created_at`.
      module Sort
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::VoiceCloneListParams::Sort) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        NAME = T.let(:name, Telnyx::VoiceCloneListParams::Sort::TaggedSymbol)
        NAME_DESC =
          T.let(:"-name", Telnyx::VoiceCloneListParams::Sort::TaggedSymbol)
        CREATED_AT =
          T.let(:created_at, Telnyx::VoiceCloneListParams::Sort::TaggedSymbol)
        CREATED_AT_DESC =
          T.let(
            :"-created_at",
            Telnyx::VoiceCloneListParams::Sort::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::VoiceCloneListParams::Sort::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
