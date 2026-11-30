# typed: strong

module Telnyx
  module Models
    module Iam
      class SettingPatchAllParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::SettingPatchAllParams, Telnyx::Internal::AnyHash)
          end

        # `true` enables IAM for the organization, and `false` disables it.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :enabled

        sig { params(enabled: T::Boolean).void }
        attr_writer :enabled

        sig do
          params(
            enabled: T::Boolean,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # `true` enables IAM for the organization, and `false` disables it.
          enabled: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            { enabled: T::Boolean, request_options: Telnyx::RequestOptions }
          )
        end
        def to_hash
        end
      end
    end
  end
end
