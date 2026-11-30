# typed: strong

module Telnyx
  module Models
    class IamRetrieveAccessLogsParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::IamRetrieveAccessLogsParams, Telnyx::Internal::AnyHash)
        end

      # The end of the time range, in ISO 8601. Defaults to now.
      sig { returns(T.nilable(Time)) }
      attr_reader :end_time

      sig { params(end_time: Time).void }
      attr_writer :end_time

      # Keeps the entries for these actions. One value, or several separated by commas.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :filter_action

      sig { params(filter_action: T::Array[String]).void }
      attr_writer :filter_action

      # Keeps the requests made with these credentials, such as an API key ID. One
      # value, or several separated by commas.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :filter_cred_id

      sig { params(filter_cred_id: T::Array[String]).void }
      attr_writer :filter_cred_id

      # Keeps the entries with these reasons. One value, or several separated by commas.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :filter_decision_reason

      sig { params(filter_decision_reason: T::Array[String]).void }
      attr_writer :filter_decision_reason

      # Keeps the allowed or the refused requests.
      sig do
        returns(
          T.nilable(
            Telnyx::IamRetrieveAccessLogsParams::FilterDecision::OrSymbol
          )
        )
      end
      attr_reader :filter_decision

      sig do
        params(
          filter_decision:
            Telnyx::IamRetrieveAccessLogsParams::FilterDecision::OrSymbol
        ).void
      end
      attr_writer :filter_decision

      # Keeps the entries of these requests. One value, or several separated by commas.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :filter_request_id

      sig { params(filter_request_id: T::Array[String]).void }
      attr_writer :filter_request_id

      # Keeps the entries where these roles allowed or denied the request. One value, or
      # several separated by commas.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :filter_role_id

      sig { params(filter_role_id: T::Array[String]).void }
      attr_writer :filter_role_id

      # Keeps the requests of these service accounts. One value, or several separated by
      # commas.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :filter_service_account_id

      sig { params(filter_service_account_id: T::Array[String]).void }
      attr_writer :filter_service_account_id

      # Keeps the requests of these users. One value, or several separated by commas.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :filter_user_id

      sig { params(filter_user_id: T::Array[String]).void }
      attr_writer :filter_user_id

      # The cursor of the next page, from `metadata.cursors.after`.
      sig { returns(T.nilable(String)) }
      attr_reader :page_after

      sig { params(page_after: String).void }
      attr_writer :page_after

      # The number of entries per page.
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      # The start of the time range, in ISO 8601. Defaults to 14 days before `end_time`.
      sig { returns(T.nilable(Time)) }
      attr_reader :start_time

      sig { params(start_time: Time).void }
      attr_writer :start_time

      sig do
        params(
          end_time: Time,
          filter_action: T::Array[String],
          filter_cred_id: T::Array[String],
          filter_decision_reason: T::Array[String],
          filter_decision:
            Telnyx::IamRetrieveAccessLogsParams::FilterDecision::OrSymbol,
          filter_request_id: T::Array[String],
          filter_role_id: T::Array[String],
          filter_service_account_id: T::Array[String],
          filter_user_id: T::Array[String],
          page_after: String,
          page_size: Integer,
          start_time: Time,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The end of the time range, in ISO 8601. Defaults to now.
        end_time: nil,
        # Keeps the entries for these actions. One value, or several separated by commas.
        filter_action: nil,
        # Keeps the requests made with these credentials, such as an API key ID. One
        # value, or several separated by commas.
        filter_cred_id: nil,
        # Keeps the entries with these reasons. One value, or several separated by commas.
        filter_decision_reason: nil,
        # Keeps the allowed or the refused requests.
        filter_decision: nil,
        # Keeps the entries of these requests. One value, or several separated by commas.
        filter_request_id: nil,
        # Keeps the entries where these roles allowed or denied the request. One value, or
        # several separated by commas.
        filter_role_id: nil,
        # Keeps the requests of these service accounts. One value, or several separated by
        # commas.
        filter_service_account_id: nil,
        # Keeps the requests of these users. One value, or several separated by commas.
        filter_user_id: nil,
        # The cursor of the next page, from `metadata.cursors.after`.
        page_after: nil,
        # The number of entries per page.
        page_size: nil,
        # The start of the time range, in ISO 8601. Defaults to 14 days before `end_time`.
        start_time: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            end_time: Time,
            filter_action: T::Array[String],
            filter_cred_id: T::Array[String],
            filter_decision_reason: T::Array[String],
            filter_decision:
              Telnyx::IamRetrieveAccessLogsParams::FilterDecision::OrSymbol,
            filter_request_id: T::Array[String],
            filter_role_id: T::Array[String],
            filter_service_account_id: T::Array[String],
            filter_user_id: T::Array[String],
            page_after: String,
            page_size: Integer,
            start_time: Time,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Keeps the allowed or the refused requests.
      module FilterDecision
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::IamRetrieveAccessLogsParams::FilterDecision)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ALLOW =
          T.let(
            :allow,
            Telnyx::IamRetrieveAccessLogsParams::FilterDecision::TaggedSymbol
          )
        DENY =
          T.let(
            :deny,
            Telnyx::IamRetrieveAccessLogsParams::FilterDecision::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::IamRetrieveAccessLogsParams::FilterDecision::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
