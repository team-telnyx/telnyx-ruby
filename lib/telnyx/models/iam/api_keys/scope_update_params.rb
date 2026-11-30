# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module APIKeys
        # @see Telnyx::Resources::Iam::APIKeys::Scopes#update
        class ScopeUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute scope_id
          #
          #   @return [String]
          required :scope_id, String

          # @!attribute actions
          #   Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
          #   which covers every action ID that starts with `number_order.`, or `*`, which
          #   covers every action. Every entry must match the catalog. Duplicates are removed.
          #
          #   @return [Array<String>]
          required :actions, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute effect
          #   Whether the statement allows or denies its actions to the key.
          #
          #   @return [Symbol, Telnyx::Models::Iam::APIKeys::ScopeUpdateParams::Effect]
          required :effect, enum: -> { Telnyx::Iam::APIKeys::ScopeUpdateParams::Effect }

          # @!method initialize(id:, scope_id:, actions:, effect:, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::APIKeys::ScopeUpdateParams} for more details.
          #
          #   @param id [String]
          #
          #   @param scope_id [String]
          #
          #   @param actions [Array<String>] Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
          #
          #   @param effect [Symbol, Telnyx::Models::Iam::APIKeys::ScopeUpdateParams::Effect] Whether the statement allows or denies its actions to the key.
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          # Whether the statement allows or denies its actions to the key.
          module Effect
            extend Telnyx::Internal::Type::Enum

            ALLOW = :allow
            DENY = :deny

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
