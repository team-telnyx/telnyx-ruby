# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      class GPUSpec < Telnyx::Internal::Type::BaseModel
        # @!attribute count
        #   A count from the type's `allowed_counts`: from one GPU up to the node's GPU
        #   count, which rents the whole node.
        #
        #   @return [Integer]
        required :count, Integer

        # @!attribute type
        #   GPU type, e.g. `B300`.
        #
        #   @return [String]
        required :type, String

        # @!method initialize(count:, type:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::GPUSpec} for more details.
        #
        #   The GPU type and count to rent. Only types listed by `GET /ai/sandbox-gpu-types`
        #   are accepted, with a count from their `allowed_counts`; anything else fails with
        #   `resources_not_allowed`. The type's largest count is a whole node of that type.
        #
        #   @param count [Integer] A count from the type's `allowed_counts`: from one GPU up to the node's GPU coun
        #
        #   @param type [String] GPU type, e.g. `B300`.
      end
    end
  end
end
