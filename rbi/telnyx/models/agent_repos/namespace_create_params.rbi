# typed: strong

module Telnyx
  module Models
    module AgentRepos
      class NamespaceCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AgentRepos::NamespaceCreateParams,
              Telnyx::Internal::AnyHash
            )
          end

        # the name of the namespace to create
        sig { returns(String) }
        attr_accessor :namespace

        # empty, "us" or "eu"
        sig { returns(T.nilable(String)) }
        attr_reader :region

        sig { params(region: String).void }
        attr_writer :region

        # Where the namespace's repositories are stored. Always `customer`: repositories
        # live in a bucket in the organization's own Telnyx Cloud Storage account.
        sig do
          returns(
            T.nilable(
              Telnyx::AgentRepos::NamespaceCreateParams::Storage::OrSymbol
            )
          )
        end
        attr_reader :storage

        sig do
          params(
            storage:
              Telnyx::AgentRepos::NamespaceCreateParams::Storage::OrSymbol
          ).void
        end
        attr_writer :storage

        sig do
          params(
            namespace: String,
            region: String,
            storage:
              Telnyx::AgentRepos::NamespaceCreateParams::Storage::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # the name of the namespace to create
          namespace:,
          # empty, "us" or "eu"
          region: nil,
          # Where the namespace's repositories are stored. Always `customer`: repositories
          # live in a bucket in the organization's own Telnyx Cloud Storage account.
          storage: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              namespace: String,
              region: String,
              storage:
                Telnyx::AgentRepos::NamespaceCreateParams::Storage::OrSymbol,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end

        # Where the namespace's repositories are stored. Always `customer`: repositories
        # live in a bucket in the organization's own Telnyx Cloud Storage account.
        module Storage
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::AgentRepos::NamespaceCreateParams::Storage)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CUSTOMER =
            T.let(
              :customer,
              Telnyx::AgentRepos::NamespaceCreateParams::Storage::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::AgentRepos::NamespaceCreateParams::Storage::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
