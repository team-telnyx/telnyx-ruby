# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::Iam#simulate
    class IamSimulateResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #   One decision per request, in the order of the requests.
      #
      #   @return [Array<Telnyx::Models::IamDecision>]
      required :data, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::IamDecision] }

      # @!method initialize(data:)
      #   @param data [Array<Telnyx::Models::IamDecision>] One decision per request, in the order of the requests.
    end
  end
end
