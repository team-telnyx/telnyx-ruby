# typed: strong

module Telnyx
  module Models
    module AI
      class SandboxListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::SandboxListParams, Telnyx::Internal::AnyHash)
          end

        # Exact sandbox name.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # Page number (1-based).
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_number

        sig { params(page_number: Integer).void }
        attr_writer :page_number

        # Number of items per page (max 100).
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_size

        sig { params(page_size: Integer).void }
        attr_writer :page_size

        # One or more states (repeat the parameter). Without it, only non-terminated
        # sandboxes are listed.
        sig { returns(T.nilable(T::Array[Telnyx::AI::SandboxState::OrSymbol])) }
        attr_reader :state

        sig { params(state: T::Array[Telnyx::AI::SandboxState::OrSymbol]).void }
        attr_writer :state

        # Filter by tags: `tag[<key>]=<value>`, repeatable; every given tag must match.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :tag

        sig { params(tag: T::Hash[Symbol, String]).void }
        attr_writer :tag

        sig do
          params(
            name: String,
            page_number: Integer,
            page_size: Integer,
            state: T::Array[Telnyx::AI::SandboxState::OrSymbol],
            tag: T::Hash[Symbol, String],
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Exact sandbox name.
          name: nil,
          # Page number (1-based).
          page_number: nil,
          # Number of items per page (max 100).
          page_size: nil,
          # One or more states (repeat the parameter). Without it, only non-terminated
          # sandboxes are listed.
          state: nil,
          # Filter by tags: `tag[<key>]=<value>`, repeatable; every given tag must match.
          tag: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              name: String,
              page_number: Integer,
              page_size: Integer,
              state: T::Array[Telnyx::AI::SandboxState::OrSymbol],
              tag: T::Hash[Symbol, String],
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
