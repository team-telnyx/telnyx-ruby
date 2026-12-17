# frozen_string_literal: true

module Telnyx
  module Models
    module MeetingBotLoginGroups
      # @see Telnyx::Resources::MeetingBotLoginGroups::Logins#delete
      class LoginDeleteParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute login_id
        #
        #   @return [String]
        required :login_id, String

        # @!method initialize(id:, login_id:, request_options: {})
        #   @param id [String]
        #   @param login_id [String]
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
