# typed: strong

module Telnyx
  module Models
    class SttIntegrationListResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::SttIntegrationListResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig { returns(T::Array[Telnyx::CommunitySttEngine]) }
      attr_accessor :data

      sig { returns(Telnyx::CommunitySttEngineListMeta) }
      attr_reader :meta

      sig { params(meta: Telnyx::CommunitySttEngineListMeta::OrHash).void }
      attr_writer :meta

      sig do
        params(
          data: T::Array[Telnyx::CommunitySttEngine::OrHash],
          meta: Telnyx::CommunitySttEngineListMeta::OrHash
        ).returns(T.attached_class)
      end
      def self.new(data:, meta:)
      end

      sig do
        override.returns(
          {
            data: T::Array[Telnyx::CommunitySttEngine],
            meta: Telnyx::CommunitySttEngineListMeta
          }
        )
      end
      def to_hash
      end
    end
  end
end
