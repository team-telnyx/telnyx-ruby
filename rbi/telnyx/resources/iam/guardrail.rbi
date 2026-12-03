# typed: strong

module Telnyx
  module Resources
    class Iam
      # Statements on the whole organization that every request must pass while IAM is
      # enabled, the owner's included.
      class Guardrail
        # Statements on the whole organization that every request must pass while IAM is
        # enabled, the owner's included.
        sig { returns(Telnyx::Resources::Iam::Guardrail::Statements) }
        attr_reader :statements

        # Deletes every statement of the organization's guardrail, so the organization has
        # no guardrail.
        #
        # Its action is `iam_guardrail.update`.
        sig { params(request_options: Telnyx::RequestOptions::OrHash).void }
        def delete_all(request_options: {})
        end

        # @api private
        sig { params(client: Telnyx::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
