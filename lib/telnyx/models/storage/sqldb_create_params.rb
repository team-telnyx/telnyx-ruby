# frozen_string_literal: true

module Telnyx
  module Models
    module Storage
      # @see Telnyx::Resources::Storage::Sqldbs#create
      class SqldbCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute name
        #   Database name. Lowercase letters, numbers, and hyphens only; must start and end
        #   with a letter or number.
        #
        #   @return [String]
        required :name, String

        # @!attribute region
        #   Region to host the database in, for example `us-east-2` or `eu-west-1`. The
        #   region is fixed at creation and cannot be changed later. Omitted values place
        #   the database in the platform's default region; regional responses expose the
        #   value as `region`.
        #
        #   @return [String, nil]
        optional :region, String

        # @!method initialize(name:, region: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Storage::SqldbCreateParams} for more details.
        #
        #   @param name [String] Database name. Lowercase letters, numbers, and hyphens only; must start and end
        #
        #   @param region [String] Region to host the database in, for example `us-east-2` or `eu-west-1`. The regi
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
