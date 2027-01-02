# typed: strong

module Telnyx
  module Models
    class IamRetrieveAccessLogsResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::IamRetrieveAccessLogsResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig do
        returns(T::Array[Telnyx::Models::IamRetrieveAccessLogsResponse::Data])
      end
      attr_accessor :data

      sig { returns(Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata) }
      attr_reader :metadata

      sig do
        params(
          metadata:
            Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::OrHash
        ).void
      end
      attr_writer :metadata

      sig do
        params(
          data:
            T::Array[
              Telnyx::Models::IamRetrieveAccessLogsResponse::Data::OrHash
            ],
          metadata:
            Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::OrHash
        ).returns(T.attached_class)
      end
      def self.new(data:, metadata:)
      end

      sig do
        override.returns(
          {
            data: T::Array[Telnyx::Models::IamRetrieveAccessLogsResponse::Data],
            metadata: Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata
          }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::IamRetrieveAccessLogsResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # The entry's ID.
        sig { returns(String) }
        attr_accessor :id

        # The action the request's route declares.
        sig { returns(T.nilable(String)) }
        attr_accessor :action

        # The granted roles with an allow statement for the action.
        sig { returns(T::Array[String]) }
        attr_accessor :allowed_role_ids

        # The ID of the credential the request used.
        sig { returns(String) }
        attr_accessor :cred_id

        # The kind of credential the request used: `apikey`, `tmptok` for a Mission
        # Control Portal session, `oauth2`, `sat` for a service account token, or `wit`
        # for the token of a workload a service account trusts.
        sig { returns(String) }
        attr_accessor :cred_type

        # Whether the request was allowed or refused.
        sig do
          returns(
            Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision::TaggedSymbol
          )
        end
        attr_accessor :decision

        # Why, as a code, such as `action_allowed`, `action_denied`, `action_not_granted`,
        # `credential_scope_required`, `credential_scope_denied`,
        # `credential_scope_not_allowed`, `guardrail_denied`, or `guardrail_not_allowed`.
        sig { returns(String) }
        attr_accessor :decision_reason

        # The granted roles with a deny statement for the action.
        sig { returns(T::Array[String]) }
        attr_accessor :denied_role_ids

        # The client address Telnyx saw.
        sig { returns(T.nilable(String)) }
        attr_accessor :ip_ingress

        # The HTTP method of the request.
        sig { returns(String) }
        attr_accessor :http_method

        # The path of the request.
        sig { returns(String) }
        attr_accessor :path

        # Identifies the type of the resource.
        sig do
          returns(
            Telnyx::Models::IamRetrieveAccessLogsResponse::Data::RecordType::TaggedSymbol
          )
        end
        attr_accessor :record_type

        # The request's `x-request-id`.
        sig { returns(T.nilable(String)) }
        attr_accessor :request_id

        # The service account that sent the request, if any.
        sig { returns(T.nilable(String)) }
        attr_accessor :service_account_id

        # When the request was decided.
        sig { returns(Time) }
        attr_accessor :timestamp

        # The user who sent the request. For a request with a service account token, or
        # one sent into a managed organization, this is an organization's ID.
        sig { returns(String) }
        attr_accessor :user_id

        sig do
          params(
            id: String,
            action: T.nilable(String),
            allowed_role_ids: T::Array[String],
            cred_id: String,
            cred_type: String,
            decision:
              Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision::OrSymbol,
            decision_reason: String,
            denied_role_ids: T::Array[String],
            ip_ingress: T.nilable(String),
            http_method: String,
            path: String,
            record_type:
              Telnyx::Models::IamRetrieveAccessLogsResponse::Data::RecordType::OrSymbol,
            request_id: T.nilable(String),
            service_account_id: T.nilable(String),
            timestamp: Time,
            user_id: String
          ).returns(T.attached_class)
        end
        def self.new(
          # The entry's ID.
          id:,
          # The action the request's route declares.
          action:,
          # The granted roles with an allow statement for the action.
          allowed_role_ids:,
          # The ID of the credential the request used.
          cred_id:,
          # The kind of credential the request used: `apikey`, `tmptok` for a Mission
          # Control Portal session, `oauth2`, `sat` for a service account token, or `wit`
          # for the token of a workload a service account trusts.
          cred_type:,
          # Whether the request was allowed or refused.
          decision:,
          # Why, as a code, such as `action_allowed`, `action_denied`, `action_not_granted`,
          # `credential_scope_required`, `credential_scope_denied`,
          # `credential_scope_not_allowed`, `guardrail_denied`, or `guardrail_not_allowed`.
          decision_reason:,
          # The granted roles with a deny statement for the action.
          denied_role_ids:,
          # The client address Telnyx saw.
          ip_ingress:,
          # The HTTP method of the request.
          http_method:,
          # The path of the request.
          path:,
          # Identifies the type of the resource.
          record_type:,
          # The request's `x-request-id`.
          request_id:,
          # The service account that sent the request, if any.
          service_account_id:,
          # When the request was decided.
          timestamp:,
          # The user who sent the request. For a request with a service account token, or
          # one sent into a managed organization, this is an organization's ID.
          user_id:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              action: T.nilable(String),
              allowed_role_ids: T::Array[String],
              cred_id: String,
              cred_type: String,
              decision:
                Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision::TaggedSymbol,
              decision_reason: String,
              denied_role_ids: T::Array[String],
              ip_ingress: T.nilable(String),
              http_method: String,
              path: String,
              record_type:
                Telnyx::Models::IamRetrieveAccessLogsResponse::Data::RecordType::TaggedSymbol,
              request_id: T.nilable(String),
              service_account_id: T.nilable(String),
              timestamp: Time,
              user_id: String
            }
          )
        end
        def to_hash
        end

        # Whether the request was allowed or refused.
        module Decision
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ALLOW =
            T.let(
              :allow,
              Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision::TaggedSymbol
            )
          DENY =
            T.let(
              :deny,
              Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::IamRetrieveAccessLogsResponse::Data::Decision::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Identifies the type of the resource.
        module RecordType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Models::IamRetrieveAccessLogsResponse::Data::RecordType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IAM_ACCESS_LOG =
            T.let(
              :iam_access_log,
              Telnyx::Models::IamRetrieveAccessLogsResponse::Data::RecordType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::IamRetrieveAccessLogsResponse::Data::RecordType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class Metadata < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata,
              Telnyx::Internal::AnyHash
            )
          end

        sig do
          returns(
            Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::Cursors
          )
        end
        attr_reader :cursors

        sig do
          params(
            cursors:
              Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::Cursors::OrHash
          ).void
        end
        attr_writer :cursors

        sig do
          params(
            cursors:
              Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::Cursors::OrHash
          ).returns(T.attached_class)
        end
        def self.new(cursors:)
        end

        sig do
          override.returns(
            {
              cursors:
                Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::Cursors
            }
          )
        end
        def to_hash
        end

        class Cursors < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata::Cursors,
                Telnyx::Internal::AnyHash
              )
            end

          # Pass it as `page[after]` to get the next page. `null` when the page holds fewer
          # entries than `page[size]`.
          sig { returns(T.nilable(String)) }
          attr_accessor :after

          sig { params(after: T.nilable(String)).returns(T.attached_class) }
          def self.new(
            # Pass it as `page[after]` to get the next page. `null` when the page holds fewer
            # entries than `page[size]`.
            after:
          )
          end

          sig { override.returns({ after: T.nilable(String) }) }
          def to_hash
          end
        end
      end
    end
  end
end
