# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class ExecRespData < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Sandboxes::ExecRespData,
                Telnyx::Internal::AnyHash
              )
            end

          # A process started in a sandbox. It keeps running when clients disconnect. Execs
          # live as long as their sandbox.
          sig { returns(Telnyx::AI::Sandboxes::Exec) }
          attr_reader :data

          sig { params(data: Telnyx::AI::Sandboxes::Exec::OrHash).void }
          attr_writer :data

          sig do
            params(data: Telnyx::AI::Sandboxes::Exec::OrHash).returns(
              T.attached_class
            )
          end
          def self.new(
            # A process started in a sandbox. It keeps running when clients disconnect. Execs
            # live as long as their sandbox.
            data:
          )
          end

          sig { override.returns({ data: Telnyx::AI::Sandboxes::Exec }) }
          def to_hash
          end
        end
      end
    end
  end
end
