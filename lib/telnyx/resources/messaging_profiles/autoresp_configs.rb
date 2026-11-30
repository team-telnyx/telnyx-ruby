# frozen_string_literal: true

module Telnyx
  module Resources
    class MessagingProfiles
      # Opt-Out Management
      class AutorespConfigs
        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::MessagingProfiles::AutorespConfigCreateParams} for more
        # details.
        #
        # Creates an auto-response rule on the specified messaging profile. Matching
        # inbound messages trigger the configured response.
        #
        # @overload create(profile_id, country_code:, keywords:, op:, resp_text: nil, request_options: {})
        #
        # @param profile_id [String] Unique identifier of the profile.
        #
        # @param country_code [String] ISO 3166-1 alpha-2 code of the sender's country the rule applies to, or `*` for
        #
        # @param keywords [Array<String>] Keywords that trigger this rule, 1 to 20 characters each. Matching ignores case
        #
        # @param op [Symbol, Telnyx::Models::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op] What a matching inbound message does: `stop` opts the sender out (creates a bloc
        #
        # @param resp_text [String] Reply sent to the sender when the rule matches.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::MessagingProfiles::AutoRespConfigResponse]
        #
        # @see Telnyx::Models::MessagingProfiles::AutorespConfigCreateParams
        def create(profile_id, params)
          parsed, options = Telnyx::MessagingProfiles::AutorespConfigCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["messaging_profiles/%1$s/autoresp_configs", profile_id],
            body: parsed,
            model: Telnyx::MessagingProfiles::AutoRespConfigResponse,
            options: options
          )
        end

        # Returns the matching criteria and response content for the specified
        # auto-response rule.
        #
        # @overload retrieve(autoresp_cfg_id, profile_id:, request_options: {})
        #
        # @param autoresp_cfg_id [String] Unique identifier of the autoresp cfg.
        #
        # @param profile_id [String] Unique identifier of the profile.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::MessagingProfiles::AutoRespConfigResponse]
        #
        # @see Telnyx::Models::MessagingProfiles::AutorespConfigRetrieveParams
        def retrieve(autoresp_cfg_id, params)
          parsed, options = Telnyx::MessagingProfiles::AutorespConfigRetrieveParams.dump_request(params)
          profile_id =
            parsed.delete(:profile_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :get,
            path: ["messaging_profiles/%1$s/autoresp_configs/%2$s", profile_id, autoresp_cfg_id],
            model: Telnyx::MessagingProfiles::AutoRespConfigResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::MessagingProfiles::AutorespConfigUpdateParams} for more
        # details.
        #
        # Replaces the configuration of the specified auto-response rule.
        #
        # @overload update(autoresp_cfg_id, profile_id:, country_code:, keywords:, op:, resp_text: nil, request_options: {})
        #
        # @param autoresp_cfg_id [String] Path param: Unique identifier of the autoresp cfg.
        #
        # @param profile_id [String] Path param: Unique identifier of the profile.
        #
        # @param country_code [String] Body param: ISO 3166-1 alpha-2 code of the sender's country the rule applies to,
        #
        # @param keywords [Array<String>] Body param: Keywords that trigger this rule, 1 to 20 characters each. Matching i
        #
        # @param op [Symbol, Telnyx::Models::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op] Body param: What a matching inbound message does: `stop` opts the sender out (cr
        #
        # @param resp_text [String] Body param: Reply sent to the sender when the rule matches.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::MessagingProfiles::AutoRespConfigResponse]
        #
        # @see Telnyx::Models::MessagingProfiles::AutorespConfigUpdateParams
        def update(autoresp_cfg_id, params)
          parsed, options = Telnyx::MessagingProfiles::AutorespConfigUpdateParams.dump_request(params)
          profile_id =
            parsed.delete(:profile_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :put,
            path: ["messaging_profiles/%1$s/autoresp_configs/%2$s", profile_id, autoresp_cfg_id],
            body: parsed,
            model: Telnyx::MessagingProfiles::AutoRespConfigResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::MessagingProfiles::AutorespConfigListParams} for more details.
        #
        # Returns the auto-response rules configured for the specified messaging profile.
        #
        # @overload list(profile_id, country_code: nil, created_at: nil, updated_at: nil, request_options: {})
        #
        # @param profile_id [String] Unique identifier of the profile.
        #
        # @param country_code [String] Filter results by country code.
        #
        # @param created_at [Telnyx::Models::MessagingProfiles::AutorespConfigListParams::CreatedAt] Consolidated created_at parameter (deepObject style). Originally: created_at[gte
        #
        # @param updated_at [Telnyx::Models::MessagingProfiles::AutorespConfigListParams::UpdatedAt] Consolidated updated_at parameter (deepObject style). Originally: updated_at[gte
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::MessagingProfiles::AutorespConfigListResponse]
        #
        # @see Telnyx::Models::MessagingProfiles::AutorespConfigListParams
        def list(profile_id, params = {})
          parsed, options = Telnyx::MessagingProfiles::AutorespConfigListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["messaging_profiles/%1$s/autoresp_configs", profile_id],
            query: query,
            model: Telnyx::Models::MessagingProfiles::AutorespConfigListResponse,
            options: options
          )
        end

        # Deletes the specified auto-response rule from the messaging profile.
        #
        # @overload delete(autoresp_cfg_id, profile_id:, request_options: {})
        #
        # @param autoresp_cfg_id [String] Unique identifier of the autoresp cfg.
        #
        # @param profile_id [String] Unique identifier of the profile.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [String]
        #
        # @see Telnyx::Models::MessagingProfiles::AutorespConfigDeleteParams
        def delete(autoresp_cfg_id, params)
          parsed, options = Telnyx::MessagingProfiles::AutorespConfigDeleteParams.dump_request(params)
          profile_id =
            parsed.delete(:profile_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :delete,
            path: ["messaging_profiles/%1$s/autoresp_configs/%2$s", profile_id, autoresp_cfg_id],
            model: String,
            options: options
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
