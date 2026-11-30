# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Files#list
        class FileListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute sandbox_id
          #
          #   @return [String]
          required :sandbox_id, String

          # @!attribute path
          #   Absolute path inside the sandbox, e.g. `/app/out.txt`, at most 4096 bytes in
          #   UTF-8.
          #
          #   @return [String]
          required :path, String

          # @!attribute list
          #   List the directory at `path` instead.
          #
          #   @return [Boolean, nil]
          optional :list, Telnyx::Internal::Type::Boolean

          # @!attribute page_number
          #   Page number (1-based).
          #
          #   @return [Integer, nil]
          optional :page_number, Integer

          # @!attribute page_size
          #   Number of items per page (max 100).
          #
          #   @return [Integer, nil]
          optional :page_size, Integer

          # @!method initialize(sandbox_id:, path:, list: nil, page_number: nil, page_size: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Sandboxes::FileListParams} for more details.
          #
          #   @param sandbox_id [String]
          #
          #   @param path [String] Absolute path inside the sandbox, e.g. `/app/out.txt`, at most 4096 bytes in UTF
          #
          #   @param list [Boolean] List the directory at `path` instead.
          #
          #   @param page_number [Integer] Page number (1-based).
          #
          #   @param page_size [Integer] Number of items per page (max 100).
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
