# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#update
      class SandboxUpdateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute sandbox_id
        #
        #   @return [String]
        required :sandbox_id, String

        # @!attribute tags
        #   Replaces the whole tag set; `{}` clears it. Your own key/value labels, e.g.
        #   `{"project": "llm-ft"}`. At most 20 tags; keys 1–63 characters, values up
        #   to 255. Filter on them with `GET /ai/sandboxes?tag[<key>]=<value>`.
        #
        #   @return [Hash{Symbol=>String}]
        required :tags, Telnyx::Internal::Type::HashOf[String]

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!method initialize(sandbox_id:, tags:, idempotency_key: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::SandboxUpdateParams} for more details.
        #
        #   @param sandbox_id [String]
        #
        #   @param tags [Hash{Symbol=>String}] Replaces the whole tag set; `{}` clears it. Your own key/value labels, e.g. `{"p
        #
        #   @param idempotency_key [String]
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
