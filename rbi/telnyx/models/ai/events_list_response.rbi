# typed: strong

module Telnyx
  module Models
    module AI
      class EventsListResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::EventsListResponse, Telnyx::Internal::AnyHash)
          end

        sig { returns(T::Array[Telnyx::AI::Missions::Runs::EventData]) }
        attr_accessor :data

        sig { returns(Telnyx::AI::InferenceMissionsMeta) }
        attr_reader :meta

        sig { params(meta: Telnyx::AI::InferenceMissionsMeta::OrHash).void }
        attr_writer :meta

        sig do
          params(
            data: T::Array[Telnyx::AI::Missions::Runs::EventData::OrHash],
            meta: Telnyx::AI::InferenceMissionsMeta::OrHash
          ).returns(T.attached_class)
        end
        def self.new(data:, meta:)
        end

        sig do
          override.returns(
            {
              data: T::Array[Telnyx::AI::Missions::Runs::EventData],
              meta: Telnyx::AI::InferenceMissionsMeta
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
