# typed: strong

module Telnyx
  module Models
    IamSettingsResponse = Iam::IamSettingsResponse

    module Iam
      class IamSettingsResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamSettingsResponse, Telnyx::Internal::AnyHash)
          end

        sig { returns(Telnyx::Iam::IamSettings) }
        attr_reader :data

        sig { params(data: Telnyx::Iam::IamSettings::OrHash).void }
        attr_writer :data

        sig do
          params(data: Telnyx::Iam::IamSettings::OrHash).returns(
            T.attached_class
          )
        end
        def self.new(data:)
        end

        sig { override.returns({ data: Telnyx::Iam::IamSettings }) }
        def to_hash
        end
      end
    end
  end
end
