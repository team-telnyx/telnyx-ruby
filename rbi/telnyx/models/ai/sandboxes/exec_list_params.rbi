# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class ExecListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Sandboxes::ExecListParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :sandbox_id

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

          # One or more statuses (repeat the parameter).
          sig do
            returns(
              T.nilable(T::Array[Telnyx::AI::Sandboxes::ExecStatus::OrSymbol])
            )
          end
          attr_reader :status

          sig do
            params(
              status: T::Array[Telnyx::AI::Sandboxes::ExecStatus::OrSymbol]
            ).void
          end
          attr_writer :status

          sig do
            params(
              sandbox_id: String,
              page_number: Integer,
              page_size: Integer,
              status: T::Array[Telnyx::AI::Sandboxes::ExecStatus::OrSymbol],
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            sandbox_id:,
            # Page number (1-based).
            page_number: nil,
            # Number of items per page (max 100).
            page_size: nil,
            # One or more statuses (repeat the parameter).
            status: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                sandbox_id: String,
                page_number: Integer,
                page_size: Integer,
                status: T::Array[Telnyx::AI::Sandboxes::ExecStatus::OrSymbol],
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
end
