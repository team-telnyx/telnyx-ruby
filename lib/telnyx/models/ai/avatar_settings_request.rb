# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      class AvatarSettingsRequest < Telnyx::Internal::Type::BaseModel
        # @!attribute avatar_id
        #   The Telnyx stock avatar or organization-owned custom avatar to render.
        #
        #   @return [String]
        required :avatar_id, String

        # @!attribute model
        #   Required avatar model identifier, separate from `avatar_id`. The supported value
        #   is `foxtrot-1`. Omission, null, and unsupported model identifiers are rejected.
        #
        #   @return [Symbol, Telnyx::Models::AI::AvatarSettingsRequest::Model]
        required :model, enum: -> { Telnyx::AI::AvatarSettingsRequest::Model }

        # @!attribute provider
        #   Selects the Telnyx open-source avatar provider.
        #
        #   @return [Symbol, :telnyx]
        required :provider, const: :telnyx

        # @!attribute background_color
        #   Solid background color to render behind the avatar, as an opaque sRGB value in
        #   `#RRGGBB` format such as `#1F1F1F`. Set either `background_color` or
        #   `background_id`, never both: use this field for a solid color, or
        #   `background_id` for a preset scene. Required when `background_id` is omitted or
        #   null. Omit this field or set it to null when `background_id` is set. Accepts
        #   uppercase or lowercase hexadecimal digits and returns the saved value in
        #   uppercase. Shorthand hex, alpha channels, color names, CSS functions,
        #   whitespace, and empty strings are not accepted.
        #
        #   @return [String, nil]
        optional :background_color, String, nil?: true

        # @!attribute background_id
        #   Preset background scene to render behind the avatar. Set either `background_id`
        #   or `background_color`, never both: use this field for a preset scene, or
        #   `background_color` for a solid color. Required when `background_color` is
        #   omitted or null. Omit this field or set it to null when `background_color` is
        #   set.
        #
        #   @return [Symbol, Telnyx::Models::AI::AvatarSettingsRequest::BackgroundID, nil]
        optional :background_id, enum: -> { Telnyx::AI::AvatarSettingsRequest::BackgroundID }, nil?: true

        # @!method initialize(avatar_id:, model:, background_color: nil, background_id: nil, provider: :telnyx)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::AvatarSettingsRequest} for more details.
        #
        #   Configuration for the Telnyx open-source avatar provider. Use a stock avatar or
        #   an organization-owned custom avatar returned by the Avatars API. Discover the
        #   available stock catalog with GET /v2/ai/avatars and filter[avatar_type]=stock;
        #   follow meta.total_pages to load every page. Set exactly one non-null background
        #   selector: `background_id` for a preset, or `background_color` for a solid color.
        #   Omit the unused selector or set it to null. Both set, neither set, or an invalid
        #   color returns HTTP 400. Saved configurations return only the selected background
        #   field. The selected background is composited behind the avatar across the full
        #   video frame before video encoding; it applies when a new avatar session starts.
        #   Updating the saved configuration does not change an active session.
        #
        #   @param avatar_id [String] The Telnyx stock avatar or organization-owned custom avatar to render.
        #
        #   @param model [Symbol, Telnyx::Models::AI::AvatarSettingsRequest::Model] Required avatar model identifier, separate from `avatar_id`. The supported value
        #
        #   @param background_color [String, nil] Solid background color to render behind the avatar, as an opaque sRGB value in `
        #
        #   @param background_id [Symbol, Telnyx::Models::AI::AvatarSettingsRequest::BackgroundID, nil] Preset background scene to render behind the avatar. Set either `background_id`
        #
        #   @param provider [Symbol, :telnyx] Selects the Telnyx open-source avatar provider.

        # Required avatar model identifier, separate from `avatar_id`. The supported value
        # is `foxtrot-1`. Omission, null, and unsupported model identifiers are rejected.
        #
        # @see Telnyx::Models::AI::AvatarSettingsRequest#model
        module Model
          extend Telnyx::Internal::Type::Enum

          FOXTROT_1 = :"foxtrot-1"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Preset background scene to render behind the avatar. Set either `background_id`
        # or `background_color`, never both: use this field for a preset scene, or
        # `background_color` for a solid color. Required when `background_color` is
        # omitted or null. Omit this field or set it to null when `background_color` is
        # set.
        #
        # @see Telnyx::Models::AI::AvatarSettingsRequest#background_id
        module BackgroundID
          extend Telnyx::Internal::Type::Enum

          OFFICE = :office
          STUDIO = :studio
          RECEPTION = :reception
          ILLUSTRATED_WORKSPACE = :illustrated_workspace

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
