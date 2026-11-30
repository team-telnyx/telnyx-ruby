# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Files#delete_all
        class FileDeleteAllParams < Telnyx::Internal::Type::BaseModel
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

          # @!attribute recursive
          #   Also delete a non-empty directory's contents.
          #
          #   @return [Boolean, nil]
          optional :recursive, Telnyx::Internal::Type::Boolean

          # @!attribute idempotency_key
          #
          #   @return [String, nil]
          optional :idempotency_key, String

          # @!method initialize(sandbox_id:, path:, recursive: nil, idempotency_key: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Sandboxes::FileDeleteAllParams} for more details.
          #
          #   @param sandbox_id [String]
          #
          #   @param path [String] Absolute path inside the sandbox, e.g. `/app/out.txt`, at most 4096 bytes in UTF
          #
          #   @param recursive [Boolean] Also delete a non-empty directory's contents.
          #
          #   @param idempotency_key [String]
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
