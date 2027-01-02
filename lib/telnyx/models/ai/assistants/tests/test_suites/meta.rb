# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Assistants
        module Tests
          module TestSuites
            class Meta < Telnyx::Internal::Type::BaseModel
              # @!attribute next_cursor
              #
              #   @return [String, nil]
              optional :next_cursor, String

              # @!attribute page_size
              #
              #   @return [Integer, nil]
              optional :page_size, Integer

              # @!method initialize(next_cursor: nil, page_size: nil)
              #   @param next_cursor [String]
              #   @param page_size [Integer]
            end
          end
        end
      end
    end
  end
end
