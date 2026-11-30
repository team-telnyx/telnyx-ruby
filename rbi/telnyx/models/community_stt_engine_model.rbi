# typed: strong

module Telnyx
  module Models
    class CommunitySttEngineModel < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::CommunitySttEngineModel, Telnyx::Internal::AnyHash)
        end

      # The model's name, sent by callers as `model` and to your engine as the `model`
      # connect parameter. 1-32 characters: lowercase letters, digits, hyphens,
      # underscores and dots, starting with a letter or digit.
      sig { returns(String) }
      attr_accessor :name

      # The languages this model supports. Omit or leave empty for no restriction. A
      # model's languages are its own.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :supported_languages

      sig { params(supported_languages: T::Array[String]).void }
      attr_writer :supported_languages

      # One model an engine offers, with the languages it supports.
      sig do
        params(name: String, supported_languages: T::Array[String]).returns(
          T.attached_class
        )
      end
      def self.new(
        # The model's name, sent by callers as `model` and to your engine as the `model`
        # connect parameter. 1-32 characters: lowercase letters, digits, hyphens,
        # underscores and dots, starting with a letter or digit.
        name:,
        # The languages this model supports. Omit or leave empty for no restriction. A
        # model's languages are its own.
        supported_languages: nil
      )
      end

      sig do
        override.returns(
          { name: String, supported_languages: T::Array[String] }
        )
      end
      def to_hash
      end
    end
  end
end
