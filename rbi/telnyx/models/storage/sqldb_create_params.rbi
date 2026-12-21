# typed: strong

module Telnyx
  module Models
    module Storage
      class SqldbCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::Storage::SqldbCreateParams, Telnyx::Internal::AnyHash)
          end

        # Database name. Lowercase letters, numbers, and hyphens only; must start and end
        # with a letter or number.
        sig { returns(String) }
        attr_accessor :name

        # Region to host the database in, for example `us-east-2` or `eu-west-1`. The
        # region is fixed at creation and cannot be changed later. Omitted values place
        # the database in the platform's default region; regional responses expose the
        # value as `region`.
        sig { returns(T.nilable(String)) }
        attr_reader :region

        sig { params(region: String).void }
        attr_writer :region

        sig do
          params(
            name: String,
            region: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Database name. Lowercase letters, numbers, and hyphens only; must start and end
          # with a letter or number.
          name:,
          # Region to host the database in, for example `us-east-2` or `eu-west-1`. The
          # region is fixed at creation and cannot be changed later. Omitted values place
          # the database in the platform's default region; regional responses expose the
          # value as `region`.
          region: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              name: String,
              region: String,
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
