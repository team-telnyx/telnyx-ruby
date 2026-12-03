# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      class IamSettings < Telnyx::Internal::Type::BaseModel
        # @!attribute enabled
        #   Whether IAM is enabled, so that granted roles decide what the organization's
        #   users and service accounts may do.
        #
        #   @return [Boolean]
        required :enabled, Telnyx::Internal::Type::Boolean

        # @!attribute organization_id
        #   The organization the settings belong to.
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamSettings::RecordType]
        required :record_type, enum: -> { Telnyx::Iam::IamSettings::RecordType }

        # @!attribute updated_at
        #   When the settings were last changed. `null` until they are first changed.
        #
        #   @return [Time, nil]
        required :updated_at, Time, nil?: true

        # @!method initialize(enabled:, organization_id:, record_type:, updated_at:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Iam::IamSettings} for more details.
        #
        #   @param enabled [Boolean] Whether IAM is enabled, so that granted roles decide what the organization's use
        #
        #   @param organization_id [String] The organization the settings belong to.
        #
        #   @param record_type [Symbol, Telnyx::Models::Iam::IamSettings::RecordType] Identifies the type of the resource.
        #
        #   @param updated_at [Time, nil] When the settings were last changed. `null` until they are first changed.

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::Iam::IamSettings#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          IAM_SETTINGS = :iam_settings

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    IamSettings = Iam::IamSettings
  end
end
