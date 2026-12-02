# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      # Statements on the whole organization that every request must pass while IAM is
      # enabled, the owner's included.
      class Guardrail
        # Statements on the whole organization that every request must pass while IAM is
        # enabled, the owner's included.
        # @return [Telnyx::Resources::Iam::Guardrail::Statements]
        attr_reader :statements

        # Deletes every statement of the organization's guardrail, so the organization has
        # no guardrail.
        #
        # Its action is `iam_guardrail.update`.
        #
        # @overload delete_all(request_options: {})
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Telnyx::Models::Iam::GuardrailDeleteAllParams
        def delete_all(params = {})
          @client.request(
            method: :delete,
            path: "iam/guardrail",
            model: NilClass,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
          @statements = Telnyx::Resources::Iam::Guardrail::Statements.new(client: client)
        end
      end
    end
  end
end
