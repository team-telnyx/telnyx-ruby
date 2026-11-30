# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class FileListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Sandboxes::FileListParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :sandbox_id

          # Absolute path inside the sandbox, e.g. `/app/out.txt`, at most 4096 bytes in
          # UTF-8.
          sig { returns(String) }
          attr_accessor :path

          # List the directory at `path` instead.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :list

          sig { params(list: T::Boolean).void }
          attr_writer :list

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

          sig do
            params(
              sandbox_id: String,
              path: String,
              list: T::Boolean,
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            sandbox_id:,
            # Absolute path inside the sandbox, e.g. `/app/out.txt`, at most 4096 bytes in
            # UTF-8.
            path:,
            # List the directory at `path` instead.
            list: nil,
            # Page number (1-based).
            page_number: nil,
            # Number of items per page (max 100).
            page_size: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                sandbox_id: String,
                path: String,
                list: T::Boolean,
                page_number: Integer,
                page_size: Integer,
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
