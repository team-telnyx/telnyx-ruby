# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::Iam::Settings::ActionsTest < Telnyx::Test::ResourceTest
  def test_apply_template_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.iam.settings.actions.apply_template(template: :enterprise)

    assert_pattern do
      response => Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse::Data | nil,
        errors: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Iam::Settings::IamError]) | nil
      }
    end
  end
end
