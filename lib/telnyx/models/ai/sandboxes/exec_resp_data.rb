# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Execs#create
        class ExecRespData < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #   A process started in a sandbox. It keeps running when clients disconnect. Execs
          #   live as long as their sandbox.
          #
          #   @return [Telnyx::Models::AI::Sandboxes::Exec]
          required :data, -> { Telnyx::AI::Sandboxes::Exec }

          # @!method initialize(data:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Sandboxes::ExecRespData} for more details.
          #
          #   @param data [Telnyx::Models::AI::Sandboxes::Exec] A process started in a sandbox. It keeps running when clients disconnect. Execs
        end
      end
    end
  end
end
