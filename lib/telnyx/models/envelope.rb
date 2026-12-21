# frozen_string_literal: true

module Telnyx
  module Models
    class Envelope < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Object]
      required :data, Telnyx::Internal::Type::Unknown

      # @!attribute meta
      #
      #   @return [Telnyx::Models::AI::Assistants::Tests::TestSuites::Meta, nil]
      optional :meta, -> { Telnyx::AI::Assistants::Tests::TestSuites::Meta }

      # @!method initialize(data:, meta: nil)
      #   @param data [Object]
      #   @param meta [Telnyx::Models::AI::Assistants::Tests::TestSuites::Meta]
    end
  end
end
