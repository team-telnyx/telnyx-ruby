# typed: strong

module Telnyx
  module Models
    module AgentRepos
      class StorageCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AgentRepos::StorageCreateParams,
              Telnyx::Internal::AnyHash
            )
          end

        # The Telnyx Cloud Storage region of the bucket: `us-central-1`, `us-east-1` or
        # `us-west-1`.
        sig { returns(String) }
        attr_accessor :region

        # The name of an existing bucket in the organization's account: 3 to 63 characters
        # of lowercase letters, digits, dots and dashes, starting and ending with a letter
        # or digit, and not shaped like an IP address. Omit it to keep the home bucket.
        sig { returns(T.nilable(String)) }
        attr_reader :bucket

        sig { params(bucket: String).void }
        attr_writer :bucket

        sig do
          params(
            region: String,
            bucket: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The Telnyx Cloud Storage region of the bucket: `us-central-1`, `us-east-1` or
          # `us-west-1`.
          region:,
          # The name of an existing bucket in the organization's account: 3 to 63 characters
          # of lowercase letters, digits, dots and dashes, starting and ending with a letter
          # or digit, and not shaped like an IP address. Omit it to keep the home bucket.
          bucket: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              region: String,
              bucket: String,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
