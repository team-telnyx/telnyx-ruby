# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Files#create
        class FileCreateResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #   A file or directory inside the sandbox.
          #
          #   @return [Telnyx::Models::AI::Sandboxes::FileEntry]
          required :data, -> { Telnyx::AI::Sandboxes::FileEntry }

          # @!method initialize(data:)
          #   @param data [Telnyx::Models::AI::Sandboxes::FileEntry] A file or directory inside the sandbox.
        end
      end
    end
  end
end
