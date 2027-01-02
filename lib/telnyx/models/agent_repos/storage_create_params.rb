# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      # @see Telnyx::Resources::AgentRepos::Storage#create
      class StorageCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute region
        #   The Telnyx Cloud Storage region of the bucket: `us-central-1`, `us-east-1` or
        #   `us-west-1`.
        #
        #   @return [String]
        required :region, String

        # @!attribute bucket
        #   The name of an existing bucket in the organization's account: 3 to 63 characters
        #   of lowercase letters, digits, dots and dashes, starting and ending with a letter
        #   or digit, and not shaped like an IP address. Omit it to keep the home bucket.
        #
        #   @return [String, nil]
        optional :bucket, String

        # @!method initialize(region:, bucket: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AgentRepos::StorageCreateParams} for more details.
        #
        #   @param region [String] The Telnyx Cloud Storage region of the bucket: `us-central-1`, `us-east-1` or `u
        #
        #   @param bucket [String] The name of an existing bucket in the organization's account: 3 to 63 characters
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
