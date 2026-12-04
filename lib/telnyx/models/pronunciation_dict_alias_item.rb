# frozen_string_literal: true

module Telnyx
  module Models
    class PronunciationDictAliasItem < Telnyx::Internal::Type::BaseModel
      # @!attribute alias_
      #   The replacement text that will be spoken instead: 1-500 characters and at most
      #   4,000 bytes (UTF-8).
      #
      #   @return [String]
      required :alias_, String, api_name: :alias

      # @!attribute text
      #   The text to match in the input: 1-200 characters and at most 1,600 bytes
      #   (UTF-8). Matching is case-insensitive. Text that starts and ends with a letter,
      #   digit or underscore matches whole words only; other text matches anywhere,
      #   including inside a word, and only its ASCII letters match case-insensitively.
      #   When items overlap, the leftmost match wins, and the longest match wins at the
      #   same position.
      #
      #   @return [String]
      required :text, String

      # @!attribute type
      #   The item type.
      #
      #   @return [Symbol, Telnyx::Models::PronunciationDictAliasItem::Type]
      required :type, enum: -> { Telnyx::PronunciationDictAliasItem::Type }

      # @!method initialize(alias_:, text:, type:)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::PronunciationDictAliasItem} for more details.
      #
      #   An alias pronunciation item. When the `text` value is found in input, it is
      #   replaced with the `alias` before speech synthesis.
      #
      #   @param alias_ [String] The replacement text that will be spoken instead: 1-500 characters and at most 4
      #
      #   @param text [String] The text to match in the input: 1-200 characters and at most 1,600 bytes (UTF-8)
      #
      #   @param type [Symbol, Telnyx::Models::PronunciationDictAliasItem::Type] The item type.

      # The item type.
      #
      # @see Telnyx::Models::PronunciationDictAliasItem#type
      module Type
        extend Telnyx::Internal::Type::Enum

        ALIAS = :alias

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
