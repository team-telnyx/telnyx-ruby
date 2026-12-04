# typed: strong

module Telnyx
  module Models
    module AI
      class TelnyxAvatarSettings < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::TelnyxAvatarSettings, Telnyx::Internal::AnyHash)
          end

        # The Telnyx stock avatar or organization-owned custom avatar to render.
        sig { returns(String) }
        attr_accessor :avatar_id

        # Required avatar model identifier, separate from `avatar_id`. The supported value
        # is `foxtrot-1`. Omission, null, and unsupported model identifiers are rejected.
        sig { returns(Telnyx::AI::TelnyxAvatarSettings::Model::TaggedSymbol) }
        attr_accessor :model

        # Selects the Telnyx open-source avatar provider.
        sig { returns(Symbol) }
        attr_accessor :provider

        # Solid background color to render behind the avatar, as an opaque sRGB value in
        # `#RRGGBB` format such as `#1F1F1F`. Set either `background_color` or
        # `background_id`, never both: use this field for a solid color, or
        # `background_id` for a preset scene. Required when `background_id` is omitted or
        # null. Omit this field or set it to null when `background_id` is set. Accepts
        # uppercase or lowercase hexadecimal digits and returns the saved value in
        # uppercase. Shorthand hex, alpha channels, color names, CSS functions,
        # whitespace, and empty strings are not accepted.
        sig { returns(T.nilable(String)) }
        attr_accessor :background_color

        # Preset background scene to render behind the avatar. Set either `background_id`
        # or `background_color`, never both: use this field for a preset scene, or
        # `background_color` for a solid color. Required when `background_color` is
        # omitted or null. Omit this field or set it to null when `background_color` is
        # set.
        sig do
          returns(
            T.nilable(
              Telnyx::AI::TelnyxAvatarSettings::BackgroundID::TaggedSymbol
            )
          )
        end
        attr_accessor :background_id

        # Configuration for the Telnyx open-source avatar provider. Use a stock avatar or
        # an organization-owned custom avatar returned by the Avatars API. Discover the
        # available stock catalog with GET /v2/ai/avatars and filter[avatar_type]=stock;
        # follow meta.total_pages to load every page. Set exactly one non-null background
        # selector: `background_id` for a preset, or `background_color` for a solid color.
        # Omit the unused selector or set it to null. Both set, neither set, or an invalid
        # color returns HTTP 400. Saved configurations return only the selected background
        # field. The selected background is composited behind the avatar across the full
        # video frame before video encoding; it applies when a new avatar session starts.
        # Updating the saved configuration does not change an active session.
        sig do
          params(
            avatar_id: String,
            model: Telnyx::AI::TelnyxAvatarSettings::Model::OrSymbol,
            background_color: T.nilable(String),
            background_id:
              T.nilable(
                Telnyx::AI::TelnyxAvatarSettings::BackgroundID::OrSymbol
              ),
            provider: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The Telnyx stock avatar or organization-owned custom avatar to render.
          avatar_id:,
          # Required avatar model identifier, separate from `avatar_id`. The supported value
          # is `foxtrot-1`. Omission, null, and unsupported model identifiers are rejected.
          model:,
          # Solid background color to render behind the avatar, as an opaque sRGB value in
          # `#RRGGBB` format such as `#1F1F1F`. Set either `background_color` or
          # `background_id`, never both: use this field for a solid color, or
          # `background_id` for a preset scene. Required when `background_id` is omitted or
          # null. Omit this field or set it to null when `background_id` is set. Accepts
          # uppercase or lowercase hexadecimal digits and returns the saved value in
          # uppercase. Shorthand hex, alpha channels, color names, CSS functions,
          # whitespace, and empty strings are not accepted.
          background_color: nil,
          # Preset background scene to render behind the avatar. Set either `background_id`
          # or `background_color`, never both: use this field for a preset scene, or
          # `background_color` for a solid color. Required when `background_color` is
          # omitted or null. Omit this field or set it to null when `background_color` is
          # set.
          background_id: nil,
          # Selects the Telnyx open-source avatar provider.
          provider: :telnyx
        )
        end

        sig do
          override.returns(
            {
              avatar_id: String,
              model: Telnyx::AI::TelnyxAvatarSettings::Model::TaggedSymbol,
              provider: Symbol,
              background_color: T.nilable(String),
              background_id:
                T.nilable(
                  Telnyx::AI::TelnyxAvatarSettings::BackgroundID::TaggedSymbol
                )
            }
          )
        end
        def to_hash
        end

        # Required avatar model identifier, separate from `avatar_id`. The supported value
        # is `foxtrot-1`. Omission, null, and unsupported model identifiers are rejected.
        module Model
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::AI::TelnyxAvatarSettings::Model)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FOXTROT_1 =
            T.let(
              :"foxtrot-1",
              Telnyx::AI::TelnyxAvatarSettings::Model::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::AI::TelnyxAvatarSettings::Model::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # Preset background scene to render behind the avatar. Set either `background_id`
        # or `background_color`, never both: use this field for a preset scene, or
        # `background_color` for a solid color. Required when `background_color` is
        # omitted or null. Omit this field or set it to null when `background_color` is
        # set.
        module BackgroundID
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::AI::TelnyxAvatarSettings::BackgroundID)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          OFFICE =
            T.let(
              :office,
              Telnyx::AI::TelnyxAvatarSettings::BackgroundID::TaggedSymbol
            )
          STUDIO =
            T.let(
              :studio,
              Telnyx::AI::TelnyxAvatarSettings::BackgroundID::TaggedSymbol
            )
          RECEPTION =
            T.let(
              :reception,
              Telnyx::AI::TelnyxAvatarSettings::BackgroundID::TaggedSymbol
            )
          ILLUSTRATED_WORKSPACE =
            T.let(
              :illustrated_workspace,
              Telnyx::AI::TelnyxAvatarSettings::BackgroundID::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::AI::TelnyxAvatarSettings::BackgroundID::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
