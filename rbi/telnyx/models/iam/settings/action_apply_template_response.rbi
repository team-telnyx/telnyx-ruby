# typed: strong

module Telnyx
  module Models
    module Iam
      module Settings
        class ActionApplyTemplateResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse,
                Telnyx::Internal::AnyHash
              )
            end

          sig do
            returns(
              T.nilable(
                Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data
              )
            )
          end
          attr_reader :data

          sig do
            params(
              data:
                Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::OrHash
            ).void
          end
          attr_writer :data

          sig { returns(T.nilable(T::Array[Telnyx::Iam::Settings::IamError])) }
          attr_reader :errors

          sig do
            params(
              errors: T::Array[Telnyx::Iam::Settings::IamError::OrHash]
            ).void
          end
          attr_writer :errors

          sig do
            params(
              data:
                Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::OrHash,
              errors: T::Array[Telnyx::Iam::Settings::IamError::OrHash]
            ).returns(T.attached_class)
          end
          def self.new(data: nil, errors: nil)
          end

          sig do
            override.returns(
              {
                data:
                  Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data,
                errors: T::Array[Telnyx::Iam::Settings::IamError]
              }
            )
          end
          def to_hash
          end

          class Data < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data,
                  Telnyx::Internal::AnyHash
                )
              end

            sig do
              returns(
                Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::RecordType::TaggedSymbol
              )
            end
            attr_accessor :record_type

            sig do
              returns(
                T::Array[
                  Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step
                ]
              )
            end
            attr_accessor :steps

            sig { returns(T::Boolean) }
            attr_accessor :success

            sig { returns(String) }
            attr_accessor :template

            sig do
              params(
                record_type:
                  Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::RecordType::OrSymbol,
                steps:
                  T::Array[
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::OrHash
                  ],
                success: T::Boolean,
                template: String
              ).returns(T.attached_class)
            end
            def self.new(record_type:, steps:, success:, template:)
            end

            sig do
              override.returns(
                {
                  record_type:
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::RecordType::TaggedSymbol,
                  steps:
                    T::Array[
                      Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step
                    ],
                  success: T::Boolean,
                  template: String
                }
              )
            end
            def to_hash
            end

            module RecordType
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::RecordType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              IAM_TEMPLATE_APPLICATION =
                T.let(
                  :iam_template_application,
                  Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::RecordType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::RecordType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class Step < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step,
                    Telnyx::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status::TaggedSymbol
                )
              end
              attr_accessor :status

              sig do
                returns(
                  Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step::TaggedSymbol
                )
              end
              attr_accessor :step

              sig { returns(T.nilable(String)) }
              attr_accessor :id

              sig do
                returns(T.nilable(T::Array[Telnyx::Iam::Settings::IamError]))
              end
              attr_reader :errors

              sig do
                params(
                  errors: T::Array[Telnyx::Iam::Settings::IamError::OrHash]
                ).void
              end
              attr_writer :errors

              sig do
                params(
                  status:
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status::OrSymbol,
                  step:
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step::OrSymbol,
                  id: T.nilable(String),
                  errors: T::Array[Telnyx::Iam::Settings::IamError::OrHash]
                ).returns(T.attached_class)
              end
              def self.new(status:, step:, id: nil, errors: nil)
              end

              sig do
                override.returns(
                  {
                    status:
                      Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status::TaggedSymbol,
                    step:
                      Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step::TaggedSymbol,
                    id: T.nilable(String),
                    errors: T::Array[Telnyx::Iam::Settings::IamError]
                  }
                )
              end
              def to_hash
              end

              module Status
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                SUCCEEDED =
                  T.let(
                    :succeeded,
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status::TaggedSymbol
                  )
                FAILED =
                  T.let(
                    :failed,
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status::TaggedSymbol
                  )
                SKIPPED =
                  T.let(
                    :skipped,
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Status::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              module Step
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                SEED_GUARDRAIL =
                  T.let(
                    :seed_guardrail,
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step::TaggedSymbol
                  )
                DENY_API_KEY_AUTHENTICATION =
                  T.let(
                    :deny_api_key_authentication,
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step::TaggedSymbol
                  )
                DENY_API_KEY_CREATION =
                  T.let(
                    :deny_api_key_creation,
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step::TaggedSymbol
                  )
                SET_SAT_LIFETIME =
                  T.let(
                    :set_sat_lifetime,
                    Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data::Step::Step::TaggedSymbol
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
    end
  end
end
