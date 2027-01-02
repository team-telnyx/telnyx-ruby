# frozen_string_literal: true

module Telnyx
  module Resources
    class AgentRepos
      # Push and import events, and their signed webhook delivery.
      class Webhook
        # Stores where the organization wants its events sent. The url must be an absolute
        # https URL and the secret 16 to 256 characters. The secret is required on every
        # put.
        #
        # @overload create(secret:, url:, enabled: nil, request_options: {})
        #
        # @param secret [String] The signing secret, 16 to 256 characters.
        #
        # @param url [String] Where events are delivered; an absolute https URL.
        #
        # @param enabled [Boolean] Whether delivery is enabled. Defaults to false.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentRepos::WebhookCreateResponse]
        #
        # @see Telnyx::Models::AgentRepos::WebhookCreateParams
        def create(params)
          parsed, options = Telnyx::AgentRepos::WebhookCreateParams.dump_request(params)
          @client.request(
            method: :put,
            path: "agent_repos/webhook",
            body: parsed,
            model: Telnyx::Models::AgentRepos::WebhookCreateResponse,
            options: options
          )
        end

        # Returns where the organization wants its events sent. The signing secret itself
        # is never in an answer; secret_set says that one is stored.
        #
        # @overload list(request_options: {})
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentRepos::WebhookListResponse]
        #
        # @see Telnyx::Models::AgentRepos::WebhookListParams
        def list(params = {})
          @client.request(
            method: :get,
            path: "agent_repos/webhook",
            model: Telnyx::Models::AgentRepos::WebhookListResponse,
            options: params[:request_options]
          )
        end

        # Removes the organization's webhook record. Succeeds also when there is none.
        # Reads no request body.
        #
        # @overload delete_all(request_options: {})
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Telnyx::Models::AgentRepos::WebhookDeleteAllParams
        def delete_all(params = {})
          @client.request(
            method: :delete,
            path: "agent_repos/webhook",
            model: NilClass,
            options: params[:request_options]
          )
        end

        # Runs one delivery pass of the organization's recorded events to its webhook, at
        # most 100 events. Reads no request body.
        #
        # @overload deliver(request_options: {})
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentRepos::WebhookDeliverResponse]
        #
        # @see Telnyx::Models::AgentRepos::WebhookDeliverParams
        def deliver(params = {})
          @client.request(
            method: :post,
            path: "agent_repos/webhook/deliver",
            model: Telnyx::Models::AgentRepos::WebhookDeliverResponse,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
