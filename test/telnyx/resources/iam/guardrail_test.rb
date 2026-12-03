# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::Iam::GuardrailTest < Telnyx::Test::ResourceTest
  def test_delete_all
    skip("Mock server tests are disabled")

    response = @telnyx.iam.guardrail.delete_all

    assert_pattern do
      response => nil
    end
  end
end
