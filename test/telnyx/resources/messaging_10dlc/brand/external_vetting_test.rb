# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::Messaging10dlc::Brand::ExternalVettingTest < Telnyx::Test::ResourceTest
  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.messaging_10dlc.brand.external_vetting.list("brandId")

    assert_pattern do
      response => ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Messaging10dlc::Brand::BrandExternalVetting])
    end
  end

  def test_imports_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.messaging_10dlc.brand.external_vetting.imports(
        "brandId",
        evp_id: "Evpid",
        vetting_id: "Vettingid"
      )

    assert_pattern do
      response => Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc
    end

    assert_pattern do
      response => {
        create_date: String | nil,
        evp_id: String | nil,
        expiration_date: Time | nil,
        valid_until: Time | nil,
        vetted_date: String | nil,
        vetting_class: String | nil,
        vetting_id: String | nil,
        vetting_score: Integer | nil,
        vetting_status: Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus | nil,
        vetting_token: String | nil
      }
    end
  end

  def test_order_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.messaging_10dlc.brand.external_vetting.order(
        "brandId",
        evp_id: "Evpid",
        vetting_class: "Vettingclass"
      )

    assert_pattern do
      response => Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc
    end

    assert_pattern do
      response => {
        create_date: String | nil,
        evp_id: String | nil,
        expiration_date: Time | nil,
        valid_until: Time | nil,
        vetted_date: String | nil,
        vetting_class: String | nil,
        vetting_id: String | nil,
        vetting_score: Integer | nil,
        vetting_status: Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus | nil,
        vetting_token: String | nil
      }
    end
  end
end
