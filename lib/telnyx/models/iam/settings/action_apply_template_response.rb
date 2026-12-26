# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Settings
        # @see Telnyx::Resources::Iam::Settings::Actions#apply_template
        class ActionApplyTemplateResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data, nil]
          optional :data, -> { Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data }

          # @!attribute errors
          #
          #   @return [Array<Telnyx::Models::Iam::Settings::IamError>, nil]
          optional :errors, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Iam::Settings::IamError] }

          # @!method initialize(data: nil, errors: nil)
          #   @param data [Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data]
          #   @param errors [Array<Telnyx::Models::Iam::Settings::IamError>]

          # @see Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse#data
          class Data < Telnyx::Internal::Type::BaseModel
            # @!attribute record_type
            #
            #   @return [Symbol, Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::RecordType]
            required :record_type,
                     enum: -> { Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::RecordType }

            # @!attribute steps
            #
            #   @return [Array<Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step>]
            required :steps,
                     -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step] }

            # @!attribute success
            #
            #   @return [Boolean]
            required :success, Telnyx::Internal::Type::Boolean

            # @!attribute template
            #
            #   @return [String]
            required :template, String

            # @!method initialize(record_type:, steps:, success:, template:)
            #   @param record_type [Symbol, Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::RecordType]
            #   @param steps [Array<Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step>]
            #   @param success [Boolean]
            #   @param template [String]

            # @see Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data#record_type
            module RecordType
              extend Telnyx::Internal::Type::Enum

              IAM_TEMPLATE_APPLICATION = :iam_template_application

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            class Step < Telnyx::Internal::Type::BaseModel
              # @!attribute status
              #
              #   @return [Symbol, Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status]
              required :status,
                       enum: -> { Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status }

              # @!attribute step
              #
              #   @return [Symbol, Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step]
              required :step, enum: -> { Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step }

              # @!attribute id
              #
              #   @return [String, nil]
              optional :id, String, nil?: true

              # @!attribute errors
              #
              #   @return [Array<Telnyx::Models::Iam::Settings::IamError>, nil]
              optional :errors, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Iam::Settings::IamError] }

              # @!method initialize(status:, step:, id: nil, errors: nil)
              #   @param status [Symbol, Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status]
              #   @param step [Symbol, Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step]
              #   @param id [String, nil]
              #   @param errors [Array<Telnyx::Models::Iam::Settings::IamError>]

              # @see Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step#status
              module Status
                extend Telnyx::Internal::Type::Enum

                SUCCEEDED = :succeeded
                FAILED = :failed
                SKIPPED = :skipped

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step#step
              module Step
                extend Telnyx::Internal::Type::Enum

                SEED_GUARDRAIL = :seed_guardrail
                DENY_API_KEY_AUTHENTICATION = :deny_api_key_authentication
                DENY_API_KEY_CREATION = :deny_api_key_creation
                SET_SAT_LIFETIME = :set_sat_lifetime

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end
      end
    end
  end
end
