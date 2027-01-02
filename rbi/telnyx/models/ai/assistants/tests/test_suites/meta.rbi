# typed: strong

module Telnyx
  module Models
    module AI
      module Assistants
        module Tests
          module TestSuites
            class Meta < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::Assistants::Tests::TestSuites::Meta,
                    Telnyx::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_reader :next_cursor

              sig { params(next_cursor: String).void }
              attr_writer :next_cursor

              sig { returns(T.nilable(Integer)) }
              attr_reader :page_size

              sig { params(page_size: Integer).void }
              attr_writer :page_size

              sig do
                params(next_cursor: String, page_size: Integer).returns(
                  T.attached_class
                )
              end
              def self.new(next_cursor: nil, page_size: nil)
              end

              sig do
                override.returns({ next_cursor: String, page_size: Integer })
              end
              def to_hash
              end
            end
          end
        end
      end
    end
  end
end
