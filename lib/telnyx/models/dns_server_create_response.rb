# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::DNSServers#create
    class DNSServerCreateResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Telnyx::Models::DNSServer, nil]
      optional :data, -> { Telnyx::DNSServer }

      # @!method initialize(data: nil)
      #   @param data [Telnyx::Models::DNSServer]
    end
  end
end
