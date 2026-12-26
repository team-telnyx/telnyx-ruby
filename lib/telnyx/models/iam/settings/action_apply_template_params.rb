# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Settings
        # @see Telnyx::Resources::Iam::Settings::Actions#apply_template
        class ActionApplyTemplateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute template
          #
          #   @return [Symbol, Telnyx::Models::Iam::Settings::ActionApplyTemplateParams::Template]
          required :template, enum: -> { Telnyx::Iam::Settings::ActionApplyTemplateParams::Template }

          # @!method initialize(template:, request_options: {})
          #   @param template [Symbol, Telnyx::Models::Iam::Settings::ActionApplyTemplateParams::Template]
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          module Template
            extend Telnyx::Internal::Type::Enum

            ENTERPRISE = :enterprise

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
