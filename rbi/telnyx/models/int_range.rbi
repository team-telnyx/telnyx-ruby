# typed: strong

module Telnyx
  module Models
    class IntRange < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Telnyx::IntRange, Telnyx::Internal::AnyHash) }

      # Per GPU: what a sandbox of this type gets, multiplied by its GPU count.
      sig { returns(Integer) }
      attr_accessor :default

      # Equal to `default`.
      sig { returns(Integer) }
      attr_accessor :max

      # A whole-number resource per GPU.
      sig { params(default: Integer, max: Integer).returns(T.attached_class) }
      def self.new(
        # Per GPU: what a sandbox of this type gets, multiplied by its GPU count.
        default:,
        # Equal to `default`.
        max:
      )
      end

      sig { override.returns({ default: Integer, max: Integer }) }
      def to_hash
      end
    end
  end
end
