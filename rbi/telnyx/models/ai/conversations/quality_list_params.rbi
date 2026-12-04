# typed: strong

module Telnyx
  module Models
    module AI
      module Conversations
        class QualityListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Conversations::QualityListParams,
                Telnyx::Internal::AnyHash
              )
            end

          # Only calls handled by this assistant.
          sig { returns(T.nilable(String)) }
          attr_reader :assistant_id

          sig { params(assistant_id: String).void }
          attr_writer :assistant_id

          # Only calls that ran this assistant version.
          sig { returns(T.nilable(String)) }
          attr_reader :assistant_version_id

          sig { params(assistant_version_id: String).void }
          attr_writer :assistant_version_id

          # Only calls that ended at or after this time (ISO 8601).
          sig { returns(T.nilable(Time)) }
          attr_reader :ended_at_gte

          sig { params(ended_at_gte: Time).void }
          attr_writer :ended_at_gte

          # Only calls that ended at or before this time (ISO 8601).
          sig { returns(T.nilable(Time)) }
          attr_reader :ended_at_lte

          sig { params(ended_at_lte: Time).void }
          attr_writer :ended_at_lte

          # Page number (1-based).
          sig { returns(T.nilable(Integer)) }
          attr_reader :page_number

          sig { params(page_number: Integer).void }
          attr_writer :page_number

          # Records per page.
          sig { returns(T.nilable(Integer)) }
          attr_reader :page_size

          sig { params(page_size: Integer).void }
          attr_writer :page_size

          sig do
            params(
              assistant_id: String,
              assistant_version_id: String,
              ended_at_gte: Time,
              ended_at_lte: Time,
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Only calls handled by this assistant.
            assistant_id: nil,
            # Only calls that ran this assistant version.
            assistant_version_id: nil,
            # Only calls that ended at or after this time (ISO 8601).
            ended_at_gte: nil,
            # Only calls that ended at or before this time (ISO 8601).
            ended_at_lte: nil,
            # Page number (1-based).
            page_number: nil,
            # Records per page.
            page_size: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                assistant_id: String,
                assistant_version_id: String,
                ended_at_gte: Time,
                ended_at_lte: Time,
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
