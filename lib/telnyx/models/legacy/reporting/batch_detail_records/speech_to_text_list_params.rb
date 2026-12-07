# frozen_string_literal: true

module Telnyx
  module Models
    module Legacy
      module Reporting
        module BatchDetailRecords
          # @see Telnyx::Resources::Legacy::Reporting::BatchDetailRecords::SpeechToText#list
          class SpeechToTextListParams < Telnyx::Internal::Type::BaseModel
            extend Telnyx::Internal::Type::RequestParameters::Converter
            include Telnyx::Internal::Type::RequestParameters

            # @!attribute page_number
            #
            #   @return [Integer, nil]
            optional :page_number, Integer

            # @!attribute page_size
            #
            #   @return [Integer, nil]
            optional :page_size, Integer

            # @!method initialize(page_number: nil, page_size: nil, request_options: {})
            #   @param page_number [Integer]
            #   @param page_size [Integer]
            #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
