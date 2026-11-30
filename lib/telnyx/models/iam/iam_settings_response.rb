# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Settings#list
      class IamSettingsResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::Iam::IamSettingsResponse::Data]
        required :data, -> { Telnyx::Iam::IamSettingsResponse::Data }

        # @!method initialize(data:)
        #   @param data [Telnyx::Models::Iam::IamSettingsResponse::Data]

        # @see Telnyx::Models::Iam::IamSettingsResponse#data
        class Data < Telnyx::Internal::Type::BaseModel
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
          #   @return [Symbol, Telnyx::Models::Iam::IamSettingsResponse::Data::RecordType]
          required :record_type, enum: -> { Telnyx::Iam::IamSettingsResponse::Data::RecordType }

          # @!attribute updated_at
          #   When the settings were last changed. `null` until they are first changed.
          #
          #   @return [Time, nil]
          required :updated_at, Time, nil?: true

          # @!method initialize(enabled:, organization_id:, record_type:, updated_at:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::IamSettingsResponse::Data} for more details.
          #
          #   @param enabled [Boolean] Whether IAM is enabled, so that granted roles decide what the organization's use
          #
          #   @param organization_id [String] The organization the settings belong to.
          #
          #   @param record_type [Symbol, Telnyx::Models::Iam::IamSettingsResponse::Data::RecordType] Identifies the type of the resource.
          #
          #   @param updated_at [Time, nil] When the settings were last changed. `null` until they are first changed.

          # Identifies the type of the resource.
          #
          # @see Telnyx::Models::Iam::IamSettingsResponse::Data#record_type
          module RecordType
            extend Telnyx::Internal::Type::Enum

            IAM_SETTINGS = :iam_settings

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end

    IamSettingsResponse = Iam::IamSettingsResponse
  end
end
