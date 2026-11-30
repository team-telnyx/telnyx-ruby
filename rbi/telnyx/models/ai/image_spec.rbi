# typed: strong

module Telnyx
  module Models
    module AI
      class ImageSpec < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::ImageSpec, Telnyx::Internal::AnyHash)
          end

        # Image reference, e.g. `ghcr.io/acme/trainer:1.4`. The image must be publicly
        # pullable and have a `linux/amd64` variant. The registry must be a public DNS
        # name; IP literals, `localhost`, single-label hosts and internal registries fail
        # with `registry_not_allowed`.
        sig { returns(String) }
        attr_accessor :ref

        # The container image to run. The image must be publicly pullable and have a
        # `linux/amd64` variant.
        sig { params(ref: String).returns(T.attached_class) }
        def self.new(
          # Image reference, e.g. `ghcr.io/acme/trainer:1.4`. The image must be publicly
          # pullable and have a `linux/amd64` variant. The registry must be a public DNS
          # name; IP literals, `localhost`, single-label hosts and internal registries fail
          # with `registry_not_allowed`.
          ref:
        )
        end

        sig { override.returns({ ref: String }) }
        def to_hash
        end
      end
    end
  end
end
