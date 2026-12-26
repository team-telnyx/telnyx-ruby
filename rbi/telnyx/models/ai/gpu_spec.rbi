# typed: strong

module Telnyx
  module Models
    module AI
      class GPUSpec < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias { T.any(Telnyx::AI::GPUSpec, Telnyx::Internal::AnyHash) }

        # A count from the type's `allowed_counts`: from one GPU up to the node's GPU
        # count, which rents the whole node.
        sig { returns(Integer) }
        attr_accessor :count

        # GPU type, e.g. `B300`.
        sig { returns(String) }
        attr_accessor :type

        # The GPU type and count to rent. Only types listed by `GET /ai/sandbox-gpu-types`
        # are accepted, with a count from their `allowed_counts`; anything else fails with
        # `resources_not_allowed`. The type's largest count is a whole node of that type.
        sig { params(count: Integer, type: String).returns(T.attached_class) }
        def self.new(
          # A count from the type's `allowed_counts`: from one GPU up to the node's GPU
          # count, which rents the whole node.
          count:,
          # GPU type, e.g. `B300`.
          type:
        )
        end

        sig { override.returns({ count: Integer, type: String }) }
        def to_hash
        end
      end
    end
  end
end
