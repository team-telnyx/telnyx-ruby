# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::UsageReports#get_options
    class UsageReportGetOptionsParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute product
      #   Product to return options (dimensions and metrics) for, for example
      #   `sip-trunking` or `messaging`. Omit it to return every product, which is the
      #   full list of valid `product` values.
      #
      #   @return [String, nil]
      optional :product, String

      # @!attribute authorization_bearer
      #   Authenticates the request with your Telnyx API V2 KEY
      #
      #   @return [String, nil]
      optional :authorization_bearer, String

      # @!method initialize(product: nil, authorization_bearer: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::UsageReportGetOptionsParams} for more details.
      #
      #   @param product [String] Product to return options (dimensions and metrics) for, for example `sip-trunkin
      #
      #   @param authorization_bearer [String] Authenticates the request with your Telnyx API V2 KEY
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
