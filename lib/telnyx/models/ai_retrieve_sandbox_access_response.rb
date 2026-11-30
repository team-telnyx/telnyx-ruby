# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::AI#retrieve_sandbox_access
    class AIRetrieveSandboxAccessResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #   Whether Sandboxes is enabled for your organization.
      #
      #   @return [Telnyx::Models::AIRetrieveSandboxAccessResponse::Data]
      required :data, -> { Telnyx::Models::AIRetrieveSandboxAccessResponse::Data }

      # @!method initialize(data:)
      #   @param data [Telnyx::Models::AIRetrieveSandboxAccessResponse::Data] Whether Sandboxes is enabled for your organization.

      # @see Telnyx::Models::AIRetrieveSandboxAccessResponse#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute whitelisted
        #   `true` when Sandboxes is enabled for your organization. Account verification,
        #   quotas and disabling (`sandboxes_disabled`, `sandbox_creation_paused`) still
        #   apply.
        #
        #   @return [Boolean]
        required :whitelisted, Telnyx::Internal::Type::Boolean

        # @!method initialize(whitelisted:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AIRetrieveSandboxAccessResponse::Data} for more details.
        #
        #   Whether Sandboxes is enabled for your organization.
        #
        #   @param whitelisted [Boolean] `true` when Sandboxes is enabled for your organization. Account verification, qu
      end
    end
  end
end
