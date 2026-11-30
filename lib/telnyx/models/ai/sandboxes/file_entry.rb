# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Files#list
        class FileEntry < Telnyx::Internal::Type::BaseModel
          # @!attribute modified_at
          #   Last modification time, by the sandbox's own clock, shown within years 1–9999.
          #
          #   @return [Time]
          required :modified_at, Time

          # @!attribute name
          #   Base name, e.g. `out.txt`.
          #
          #   @return [String]
          required :name, String

          # @!attribute path
          #   Absolute path, e.g. `/app/out.txt`.
          #
          #   @return [String]
          required :path, String

          # @!attribute size_bytes
          #   The size the sandbox's file system reports for the entry itself, in bytes: a
          #   file's length, a symlink's target string, a directory's own size (often 4096).
          #
          #   @return [Integer]
          required :size_bytes, Integer

          # @!attribute type
          #   What the path is: a regular `file`, a `directory`, a `symlink`, or `other` (a
          #   device, FIFO or socket).
          #
          #   @return [Symbol, Telnyx::Models::AI::Sandboxes::FileEntry::Type]
          required :type, enum: -> { Telnyx::AI::Sandboxes::FileEntry::Type }

          # @!method initialize(modified_at:, name:, path:, size_bytes:, type:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Sandboxes::FileEntry} for more details.
          #
          #   A file or directory inside the sandbox.
          #
          #   @param modified_at [Time] Last modification time, by the sandbox's own clock, shown within years 1–9999.
          #
          #   @param name [String] Base name, e.g. `out.txt`.
          #
          #   @param path [String] Absolute path, e.g. `/app/out.txt`.
          #
          #   @param size_bytes [Integer] The size the sandbox's file system reports for the entry itself, in bytes: a fil
          #
          #   @param type [Symbol, Telnyx::Models::AI::Sandboxes::FileEntry::Type] What the path is: a regular `file`, a `directory`, a `symlink`, or `other`

          # What the path is: a regular `file`, a `directory`, a `symlink`, or `other` (a
          # device, FIFO or socket).
          #
          # @see Telnyx::Models::AI::Sandboxes::FileEntry#type
          module Type
            extend Telnyx::Internal::Type::Enum

            FILE = :file
            DIRECTORY = :directory
            SYMLINK = :symlink
            OTHER = :other

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
