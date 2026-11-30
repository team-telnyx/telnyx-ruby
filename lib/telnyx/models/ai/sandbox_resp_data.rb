# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#create
      class SandboxRespData < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #   A sandbox: one container image running in its own virtual machine. Terminated
        #   sandboxes stay readable for at least 30 days.
        #
        #   @return [Telnyx::Models::AI::Sandbox]
        required :data, -> { Telnyx::AI::Sandbox }

        # @!method initialize(data:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::SandboxRespData} for more details.
        #
        #   @param data [Telnyx::Models::AI::Sandbox] A sandbox: one container image running in its own virtual machine. Terminated sa
      end
    end
  end
end
