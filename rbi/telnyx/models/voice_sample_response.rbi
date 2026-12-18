# typed: strong

module Telnyx
  module Models
    class VoiceSampleResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::VoiceSampleResponse, Telnyx::Internal::AnyHash)
        end

      # A reusable reference recording for voice cloning.
      sig { returns(T.nilable(Telnyx::VoiceSampleData)) }
      attr_reader :data

      sig { params(data: Telnyx::VoiceSampleData::OrHash).void }
      attr_writer :data

      # Response envelope for a single voice sample.
      sig do
        params(data: Telnyx::VoiceSampleData::OrHash).returns(T.attached_class)
      end
      def self.new(
        # A reusable reference recording for voice cloning.
        data: nil
      )
      end

      sig { override.returns({ data: Telnyx::VoiceSampleData }) }
      def to_hash
      end
    end
  end
end
