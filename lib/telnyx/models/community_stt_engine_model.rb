# frozen_string_literal: true

module Telnyx
  module Models
    class CommunitySttEngineModel < Telnyx::Internal::Type::BaseModel
      # @!attribute name
      #   The model's name, sent by callers as `model` and to your engine as the `model`
      #   connect parameter. 1-32 characters: lowercase letters, digits, hyphens,
      #   underscores and dots, starting with a letter or digit.
      #
      #   @return [String]
      required :name, String

      # @!attribute supported_languages
      #   The languages this model supports. Omit or leave empty for no restriction. A
      #   model's languages are its own.
      #
      #   @return [Array<String>, nil]
      optional :supported_languages, Telnyx::Internal::Type::ArrayOf[String]

      # @!method initialize(name:, supported_languages: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::CommunitySttEngineModel} for more details.
      #
      #   One model an engine offers, with the languages it supports.
      #
      #   @param name [String] The model's name, sent by callers as `model` and to your engine as the `model` c
      #
      #   @param supported_languages [Array<String>] The languages this model supports. Omit or leave empty for no restriction. A mod
    end
  end
end
