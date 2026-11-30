# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class FileEntry < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Telnyx::AI::Sandboxes::FileEntry, Telnyx::Internal::AnyHash)
            end

          # Last modification time, by the sandbox's own clock, shown within years 1–9999.
          sig { returns(Time) }
          attr_accessor :modified_at

          # Base name, e.g. `out.txt`.
          sig { returns(String) }
          attr_accessor :name

          # Absolute path, e.g. `/app/out.txt`.
          sig { returns(String) }
          attr_accessor :path

          # The size the sandbox's file system reports for the entry itself, in bytes: a
          # file's length, a symlink's target string, a directory's own size (often 4096).
          sig { returns(Integer) }
          attr_accessor :size_bytes

          # What the path is: a regular `file`, a `directory`, a `symlink`, or `other` (a
          # device, FIFO or socket).
          sig { returns(Telnyx::AI::Sandboxes::FileEntry::Type::TaggedSymbol) }
          attr_accessor :type

          # A file or directory inside the sandbox.
          sig do
            params(
              modified_at: Time,
              name: String,
              path: String,
              size_bytes: Integer,
              type: Telnyx::AI::Sandboxes::FileEntry::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Last modification time, by the sandbox's own clock, shown within years 1–9999.
            modified_at:,
            # Base name, e.g. `out.txt`.
            name:,
            # Absolute path, e.g. `/app/out.txt`.
            path:,
            # The size the sandbox's file system reports for the entry itself, in bytes: a
            # file's length, a symlink's target string, a directory's own size (often 4096).
            size_bytes:,
            # What the path is: a regular `file`, a `directory`, a `symlink`, or `other` (a
            # device, FIFO or socket).
            type:
          )
          end

          sig do
            override.returns(
              {
                modified_at: Time,
                name: String,
                path: String,
                size_bytes: Integer,
                type: Telnyx::AI::Sandboxes::FileEntry::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # What the path is: a regular `file`, a `directory`, a `symlink`, or `other` (a
          # device, FIFO or socket).
          module Type
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Telnyx::AI::Sandboxes::FileEntry::Type)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FILE =
              T.let(:file, Telnyx::AI::Sandboxes::FileEntry::Type::TaggedSymbol)
            DIRECTORY =
              T.let(
                :directory,
                Telnyx::AI::Sandboxes::FileEntry::Type::TaggedSymbol
              )
            SYMLINK =
              T.let(
                :symlink,
                Telnyx::AI::Sandboxes::FileEntry::Type::TaggedSymbol
              )
            OTHER =
              T.let(
                :other,
                Telnyx::AI::Sandboxes::FileEntry::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[Telnyx::AI::Sandboxes::FileEntry::Type::TaggedSymbol]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
