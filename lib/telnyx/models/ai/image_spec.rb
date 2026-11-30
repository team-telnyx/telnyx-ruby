# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      class ImageSpec < Telnyx::Internal::Type::BaseModel
        # @!attribute ref
        #   Image reference, e.g. `ghcr.io/acme/trainer:1.4`. The image must be publicly
        #   pullable and have a `linux/amd64` variant. The registry must be a public DNS
        #   name; IP literals, `localhost`, single-label hosts and internal registries fail
        #   with `registry_not_allowed`.
        #
        #   @return [String]
        required :ref, String

        # @!method initialize(ref:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::ImageSpec} for more details.
        #
        #   The container image to run. The image must be publicly pullable and have a
        #   `linux/amd64` variant.
        #
        #   @param ref [String] Image reference, e.g. `ghcr.io/acme/trainer:1.4`. The image must be publicly pul
      end
    end
  end
end
