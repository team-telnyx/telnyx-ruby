# typed: strong

module Telnyx
  module Models
    module Iam
      module Settings
        class ActionApplyTemplateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Settings::ActionApplyTemplateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig do
            returns(
              Telnyx::Iam::Settings::ActionApplyTemplateParams::Template::OrSymbol
            )
          end
          attr_accessor :template

          sig do
            params(
              template:
                Telnyx::Iam::Settings::ActionApplyTemplateParams::Template::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(template:, request_options: {})
          end

          sig do
            override.returns(
              {
                template:
                  Telnyx::Iam::Settings::ActionApplyTemplateParams::Template::OrSymbol,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          module Template
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Iam::Settings::ActionApplyTemplateParams::Template
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENTERPRISE =
              T.let(
                :enterprise,
                Telnyx::Iam::Settings::ActionApplyTemplateParams::Template::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::Settings::ActionApplyTemplateParams::Template::TaggedSymbol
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
