# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::Iam#retrieve_access_logs
    class IamRetrieveAccessLogsResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<Telnyx::Models::IamRetrieveAccessLogsResponse::Data>]
      required :data,
               -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::IamRetrieveAccessLogsResponse::Data] }

      # @!attribute metadata
      #
      #   @return [Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata]
      required :metadata, -> { Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata }

      # @!method initialize(data:, metadata:)
      #   @param data [Array<Telnyx::Models::IamRetrieveAccessLogsResponse::Data>]
      #   @param metadata [Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata]

      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   The entry's ID.
        #
        #   @return [String]
        required :id, String

        # @!attribute action
        #   The action the request's route declares.
        #
        #   @return [String, nil]
        required :action, String, nil?: true

        # @!attribute allowed_role_ids
        #   The granted roles with an allow statement for the action.
        #
        #   @return [Array<String>]
        required :allowed_role_ids, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute cred_id
        #   The ID of the credential the request used.
        #
        #   @return [String]
        required :cred_id, String

        # @!attribute cred_type
        #   The kind of credential the request used: `apikey`, `tmptok` for a Mission
        #   Control Portal session, `oauth2`, `sat` for a service account token, or `wit`
        #   for the token of a workload a service account trusts.
        #
        #   @return [String]
        required :cred_type, String

        # @!attribute decision
        #   Whether the request was allowed or refused.
        #
        #   @return [Symbol, Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision]
        required :decision, enum: -> { Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision }

        # @!attribute decision_reason
        #   Why, as a code, such as `action_allowed`, `action_denied`, `action_not_granted`,
        #   `credential_scope_required`, `credential_scope_denied`,
        #   `credential_scope_not_allowed`, `guardrail_denied`, or `guardrail_not_allowed`.
        #
        #   @return [String]
        required :decision_reason, String

        # @!attribute denied_role_ids
        #   The granted roles with a deny statement for the action.
        #
        #   @return [Array<String>]
        required :denied_role_ids, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute ip_ingress
        #   The client address Telnyx saw.
        #
        #   @return [String, nil]
        required :ip_ingress, String, nil?: true

        # @!attribute http_method
        #   The HTTP method of the request.
        #
        #   @return [String]
        required :http_method, String, api_name: :method

        # @!attribute path
        #   The path of the request.
        #
        #   @return [String]
        required :path, String

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::IamRetrieveAccessLogsResponse::Data::RecordType]
        required :record_type, enum: -> { Telnyx::Models::IamRetrieveAccessLogsResponse::Data::RecordType }

        # @!attribute request_id
        #   The request's `x-request-id`.
        #
        #   @return [String, nil]
        required :request_id, String, nil?: true

        # @!attribute service_account_id
        #   The service account that sent the request, if any.
        #
        #   @return [String, nil]
        required :service_account_id, String, nil?: true

        # @!attribute timestamp
        #   When the request was decided.
        #
        #   @return [Time]
        required :timestamp, Time

        # @!attribute user_id
        #   The user who sent the request. For a request with a service account token, or
        #   one sent into a managed organization, this is an organization's ID.
        #
        #   @return [String]
        required :user_id, String

        # @!method initialize(id:, action:, allowed_role_ids:, cred_id:, cred_type:, decision:, decision_reason:, denied_role_ids:, ip_ingress:, http_method:, path:, record_type:, request_id:, service_account_id:, timestamp:, user_id:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::IamRetrieveAccessLogsResponse::Data} for more details.
        #
        #   @param id [String] The entry's ID.
        #
        #   @param action [String, nil] The action the request's route declares.
        #
        #   @param allowed_role_ids [Array<String>] The granted roles with an allow statement for the action.
        #
        #   @param cred_id [String] The ID of the credential the request used.
        #
        #   @param cred_type [String] The kind of credential the request used: `apikey`, `tmptok` for a Mission Contro
        #
        #   @param decision [Symbol, Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision] Whether the request was allowed or refused.
        #
        #   @param decision_reason [String] Why, as a code, such as `action_allowed`, `action_denied`, `action_not_granted`,
        #
        #   @param denied_role_ids [Array<String>] The granted roles with a deny statement for the action.
        #
        #   @param ip_ingress [String, nil] The client address Telnyx saw.
        #
        #   @param http_method [String] The HTTP method of the request.
        #
        #   @param path [String] The path of the request.
        #
        #   @param record_type [Symbol, Telnyx::Models::IamRetrieveAccessLogsResponse::Data::RecordType] Identifies the type of the resource.
        #
        #   @param request_id [String, nil] The request's `x-request-id`.
        #
        #   @param service_account_id [String, nil] The service account that sent the request, if any.
        #
        #   @param timestamp [Time] When the request was decided.
        #
        #   @param user_id [String] The user who sent the request. For a request with a service account token, or on

        # Whether the request was allowed or refused.
        #
        # @see Telnyx::Models::IamRetrieveAccessLogsResponse::Data#decision
        module Decision
          extend Telnyx::Internal::Type::Enum

          ALLOW = :allow
          DENY = :deny

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::IamRetrieveAccessLogsResponse::Data#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          IAM_ACCESS_LOG = :iam_access_log

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see Telnyx::Models::IamRetrieveAccessLogsResponse#metadata
      class Metadata < Telnyx::Internal::Type::BaseModel
        # @!attribute cursors
        #
        #   @return [Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::Cursors]
        required :cursors, -> { Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::Cursors }

        # @!method initialize(cursors:)
        #   @param cursors [Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::Cursors]

        # @see Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata#cursors
        class Cursors < Telnyx::Internal::Type::BaseModel
          # @!attribute after
          #   Pass it as `page[after]` to get the next page. `null` when the page holds fewer
          #   entries than `page[size]`.
          #
          #   @return [String, nil]
          required :after, String, nil?: true

          # @!method initialize(after:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::Cursors} for more
          #   details.
          #
          #   @param after [String, nil] Pass it as `page[after]` to get the next page. `null` when the page holds fewer
        end
      end
    end
  end
end
