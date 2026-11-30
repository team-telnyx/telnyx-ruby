# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class FileCreateResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AI::Sandboxes::FileCreateResponse,
                Telnyx::Internal::AnyHash
              )
            end

          # A file or directory inside the sandbox.
          sig { returns(Telnyx::AI::Sandboxes::FileEntry) }
          attr_reader :data

          sig { params(data: Telnyx::AI::Sandboxes::FileEntry::OrHash).void }
          attr_writer :data

          sig do
            params(data: Telnyx::AI::Sandboxes::FileEntry::OrHash).returns(
              T.attached_class
            )
          end
          def self.new(
            # A file or directory inside the sandbox.
            data:
          )
          end

          sig { override.returns({ data: Telnyx::AI::Sandboxes::FileEntry }) }
          def to_hash
          end
        end
      end
    end
  end
end
