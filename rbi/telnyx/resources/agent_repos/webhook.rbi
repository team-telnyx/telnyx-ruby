# typed: strong

module Telnyx
  module Resources
    class AgentRepos
      # Push and import events, and their signed webhook delivery.
      class Webhook
        # Stores where the organization wants its events sent. The url must be an absolute
        # https URL and the secret 16 to 256 characters. The secret is required on every
        # put.
        sig do
          params(
            secret: String,
            url: String,
            enabled: T::Boolean,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AgentRepos::WebhookCreateResponse)
        end
        def create(
          # The signing secret, 16 to 256 characters.
          secret:,
          # Where events are delivered; an absolute https URL.
          url:,
          # Whether delivery is enabled. Defaults to false.
          enabled: nil,
          request_options: {}
        )
        end

        # Returns where the organization wants its events sent. The signing secret itself
        # is never in an answer; secret_set says that one is stored.
        sig do
          params(request_options: Telnyx::RequestOptions::OrHash).returns(
            Telnyx::Models::AgentRepos::WebhookListResponse
          )
        end
        def list(request_options: {})
        end

        # Removes the organization's webhook record. Succeeds also when there is none.
        # Reads no request body.
        sig { params(request_options: Telnyx::RequestOptions::OrHash).void }
        def delete_all(request_options: {})
        end

        # Runs one delivery pass of the organization's recorded events to its webhook, at
        # most 100 events. Reads no request body.
        sig do
          params(request_options: Telnyx::RequestOptions::OrHash).returns(
            Telnyx::Models::AgentRepos::WebhookDeliverResponse
          )
        end
        def deliver(request_options: {})
        end

        # @api private
        sig { params(client: Telnyx::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
