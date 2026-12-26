# frozen_string_literal: true

module Telnyx
  module Models
    module MeetingBotLoginGroups
      # @see Telnyx::Resources::MeetingBotLoginGroups::Logins#create
      class LoginCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute body
        #   The body depends on the group's platform. Uploading an address that is already
        #   in the group replaces its secret and resets its sign-in status.
        #
        #   @return [Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin, Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin]
        required :body, union: -> { Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body }

        # @!method initialize(id:, body:, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams} for more details.
        #
        #   @param id [String]
        #
        #   @param body [Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin, Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin] The body depends on the group's platform. Uploading an address that is already i
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

        # The body depends on the group's platform. Uploading an address that is already
        # in the group replaces its secret and resets its sign-in status.
        module Body
          extend Telnyx::Internal::Type::Union

          variant -> { Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin }

          variant -> { Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin }

          class TeamsLogin < Telnyx::Internal::Type::BaseModel
            # @!attribute email
            #   Microsoft 365 work account address.
            #
            #   @return [String]
            required :email, String

            request_only do
              # @!attribute password
              #   The account's password, on a single line. The account must not require
              #   multi-factor authentication.
              #
              #   @return [String]
              required :password, String
            end

            # @!method initialize(email:, password:)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin} for
            #   more details.
            #
            #   @param email [String] Microsoft 365 work account address.
            #
            #   @param password [String] The account's password, on a single line. The account must not require multi-fac
          end

          class GoogleMeetLogin < Telnyx::Internal::Type::BaseModel
            # @!attribute email
            #   Google Workspace user address.
            #
            #   @return [String]
            required :email, String

            # @!attribute workspace_domain
            #   Workspace domain used as the SAML issuer. Defaults to the domain of `email`.
            #
            #   @return [String, nil]
            optional :workspace_domain, String

            request_only do
              # @!attribute certificate
              #   PEM X.509 certificate uploaded as the verification certificate of the Workspace
              #   single sign-on profile.
              #
              #   @return [String]
              required :certificate, String

              # @!attribute private_key
              #   PEM RSA private key matching `certificate`, used to sign the SAML response for
              #   this user.
              #
              #   @return [String]
              required :private_key, String
            end

            # @!method initialize(certificate:, email:, private_key:, workspace_domain: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin}
            #   for more details.
            #
            #   @param certificate [String] PEM X.509 certificate uploaded as the verification certificate of the Workspace
            #
            #   @param email [String] Google Workspace user address.
            #
            #   @param private_key [String] PEM RSA private key matching `certificate`, used to sign the SAML response for t
            #
            #   @param workspace_domain [String] Workspace domain used as the SAML issuer. Defaults to the domain of `email`.
          end

          # @!method self.variants
          #   @return [Array(Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin, Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin)]
        end
      end
    end
  end
end
