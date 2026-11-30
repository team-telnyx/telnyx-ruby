# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::SttIntegrations#list
    class SttIntegrationListResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<Telnyx::Models::CommunitySttEngine>]
      required :data, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::CommunitySttEngine] }

      # @!attribute meta
      #
      #   @return [Telnyx::Models::CommunitySttEngineListMeta]
      required :meta, -> { Telnyx::CommunitySttEngineListMeta }

      # @!method initialize(data:, meta:)
      #   @param data [Array<Telnyx::Models::CommunitySttEngine>]
      #   @param meta [Telnyx::Models::CommunitySttEngineListMeta]
    end
  end
end
