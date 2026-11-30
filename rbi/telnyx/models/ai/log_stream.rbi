# typed: strong

module Telnyx
  module Models
    module AI
      # Which output stream a line came from.
      module LogStream
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Telnyx::AI::LogStream) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        STDOUT = T.let(:stdout, Telnyx::AI::LogStream::TaggedSymbol)
        STDERR = T.let(:stderr, Telnyx::AI::LogStream::TaggedSymbol)

        sig { override.returns(T::Array[Telnyx::AI::LogStream::TaggedSymbol]) }
        def self.values
        end
      end
    end
  end
end
