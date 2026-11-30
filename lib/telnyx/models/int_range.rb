# frozen_string_literal: true

module Telnyx
  module Models
    class IntRange < Telnyx::Internal::Type::BaseModel
      # @!attribute default
      #   Per GPU: what a sandbox of this type gets, multiplied by its GPU count.
      #
      #   @return [Integer]
      required :default, Integer

      # @!attribute max
      #   Equal to `default`.
      #
      #   @return [Integer]
      required :max, Integer

      # @!method initialize(default:, max:)
      #   A whole-number resource per GPU.
      #
      #   @param default [Integer] Per GPU: what a sandbox of this type gets, multiplied by its GPU count.
      #
      #   @param max [Integer] Equal to `default`.
    end
  end
end
