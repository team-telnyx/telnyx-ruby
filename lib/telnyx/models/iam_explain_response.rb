# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::Iam#explain
    class IamExplainResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Telnyx::Models::IamDecision]
      required :data, -> { Telnyx::IamDecision }

      # @!method initialize(data:)
      #   @param data [Telnyx::Models::IamDecision]
    end
  end
end
