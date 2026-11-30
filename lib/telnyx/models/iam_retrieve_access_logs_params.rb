# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::Iam#retrieve_access_logs
    class IamRetrieveAccessLogsParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute end_time
      #   The end of the time range, in ISO 8601. Defaults to now.
      #
      #   @return [Time, nil]
      optional :end_time, Time

      # @!attribute filter_action
      #   Keeps the entries for these actions. One value, or several separated by commas.
      #
      #   @return [Array<String>, nil]
      optional :filter_action, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute filter_cred_id
      #   Keeps the requests made with these credentials, such as an API key ID. One
      #   value, or several separated by commas.
      #
      #   @return [Array<String>, nil]
      optional :filter_cred_id, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute filter_decision_reason
      #   Keeps the entries with these reasons. One value, or several separated by commas.
      #
      #   @return [Array<String>, nil]
      optional :filter_decision_reason, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute filter_decision
      #   Keeps the allowed or the refused requests.
      #
      #   @return [Symbol, Telnyx::Models::IamRetrieveAccessLogsParams::FilterDecision, nil]
      optional :filter_decision, enum: -> { Telnyx::IamRetrieveAccessLogsParams::FilterDecision }

      # @!attribute filter_request_id
      #   Keeps the entries of these requests. One value, or several separated by commas.
      #
      #   @return [Array<String>, nil]
      optional :filter_request_id, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute filter_role_id
      #   Keeps the entries where these roles allowed or denied the request. One value, or
      #   several separated by commas.
      #
      #   @return [Array<String>, nil]
      optional :filter_role_id, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute filter_service_account_id
      #   Keeps the requests of these service accounts. One value, or several separated by
      #   commas.
      #
      #   @return [Array<String>, nil]
      optional :filter_service_account_id, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute filter_user_id
      #   Keeps the requests of these users. One value, or several separated by commas.
      #
      #   @return [Array<String>, nil]
      optional :filter_user_id, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute page_after
      #   The cursor of the next page, from `metadata.cursors.after`.
      #
      #   @return [String, nil]
      optional :page_after, String

      # @!attribute page_size
      #   The number of entries per page.
      #
      #   @return [Integer, nil]
      optional :page_size, Integer

      # @!attribute start_time
      #   The start of the time range, in ISO 8601. Defaults to 14 days before `end_time`.
      #
      #   @return [Time, nil]
      optional :start_time, Time

      # @!method initialize(end_time: nil, filter_action: nil, filter_cred_id: nil, filter_decision_reason: nil, filter_decision: nil, filter_request_id: nil, filter_role_id: nil, filter_service_account_id: nil, filter_user_id: nil, page_after: nil, page_size: nil, start_time: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::IamRetrieveAccessLogsParams} for more details.
      #
      #   @param end_time [Time] The end of the time range, in ISO 8601. Defaults to now.
      #
      #   @param filter_action [Array<String>] Keeps the entries for these actions. One value, or several separated by commas.
      #
      #   @param filter_cred_id [Array<String>] Keeps the requests made with these credentials, such as an API key ID. One value
      #
      #   @param filter_decision_reason [Array<String>] Keeps the entries with these reasons. One value, or several separated by commas.
      #
      #   @param filter_decision [Symbol, Telnyx::Models::IamRetrieveAccessLogsParams::FilterDecision] Keeps the allowed or the refused requests.
      #
      #   @param filter_request_id [Array<String>] Keeps the entries of these requests. One value, or several separated by commas.
      #
      #   @param filter_role_id [Array<String>] Keeps the entries where these roles allowed or denied the request. One value, or
      #
      #   @param filter_service_account_id [Array<String>] Keeps the requests of these service accounts. One value, or several separated by
      #
      #   @param filter_user_id [Array<String>] Keeps the requests of these users. One value, or several separated by commas.
      #
      #   @param page_after [String] The cursor of the next page, from `metadata.cursors.after`.
      #
      #   @param page_size [Integer] The number of entries per page.
      #
      #   @param start_time [Time] The start of the time range, in ISO 8601. Defaults to 14 days before `end_time`.
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Keeps the allowed or the refused requests.
      module FilterDecision
        extend Telnyx::Internal::Type::Enum

        ALLOW = :allow
        DENY = :deny

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
