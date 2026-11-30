# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # Which output stream a line came from.
      module LogStream
        extend Telnyx::Internal::Type::Enum

        STDOUT = :stdout
        STDERR = :stderr

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
