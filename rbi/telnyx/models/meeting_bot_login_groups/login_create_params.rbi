# typed: strong

module Telnyx
  module Models
    module MeetingBotLoginGroups
      class LoginCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::MeetingBotLoginGroups::LoginCreateParams,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        # The body depends on the group's platform. Uploading an address that is already
        # in the group replaces its secret and resets its sign-in status.
        sig do
          returns(
            T.any(
              Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin,
              Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin
            )
          )
        end
        attr_accessor :body

        sig do
          params(
            id: String,
            body:
              T.any(
                Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin::OrHash,
                Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin::OrHash
              ),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # The body depends on the group's platform. Uploading an address that is already
          # in the group replaces its secret and resets its sign-in status.
          body:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              id: String,
              body:
                T.any(
                  Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin,
                  Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin
                ),
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end

        # The body depends on the group's platform. Uploading an address that is already
        # in the group replaces its secret and resets its sign-in status.
        module Body
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin,
                Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin
              )
            end

          class TeamsLogin < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin,
                  Telnyx::Internal::AnyHash
                )
              end

            # Microsoft 365 work account address.
            sig { returns(String) }
            attr_accessor :email

            # The account's password, on a single line. The account must not require
            # multi-factor authentication.
            sig { returns(String) }
            attr_accessor :password

            sig do
              params(email: String, password: String).returns(T.attached_class)
            end
            def self.new(
              # Microsoft 365 work account address.
              email:,
              # The account's password, on a single line. The account must not require
              # multi-factor authentication.
              password:
            )
            end

            sig { override.returns({ email: String, password: String }) }
            def to_hash
            end
          end

          class GoogleMeetLogin < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin,
                  Telnyx::Internal::AnyHash
                )
              end

            # Google Workspace user address.
            sig { returns(String) }
            attr_accessor :email

            # Workspace domain used as the SAML issuer. Defaults to the domain of `email`.
            sig { returns(T.nilable(String)) }
            attr_reader :workspace_domain

            sig { params(workspace_domain: String).void }
            attr_writer :workspace_domain

            # PEM X.509 certificate uploaded as the verification certificate of the Workspace
            # single sign-on profile.
            sig { returns(String) }
            attr_accessor :certificate

            # PEM RSA private key matching `certificate`, used to sign the SAML response for
            # this user.
            sig { returns(String) }
            attr_accessor :private_key

            sig do
              params(
                certificate: String,
                email: String,
                private_key: String,
                workspace_domain: String
              ).returns(T.attached_class)
            end
            def self.new(
              # PEM X.509 certificate uploaded as the verification certificate of the Workspace
              # single sign-on profile.
              certificate:,
              # Google Workspace user address.
              email:,
              # PEM RSA private key matching `certificate`, used to sign the SAML response for
              # this user.
              private_key:,
              # Workspace domain used as the SAML issuer. Defaults to the domain of `email`.
              workspace_domain: nil
            )
            end

            sig do
              override.returns(
                {
                  certificate: String,
                  email: String,
                  private_key: String,
                  workspace_domain: String
                }
              )
            end
            def to_hash
            end
          end

          sig do
            override.returns(
              T::Array[
                Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::Variants
              ]
            )
          end
          def self.variants
          end
        end
      end
    end
  end
end
