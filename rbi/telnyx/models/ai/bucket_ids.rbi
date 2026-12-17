# typed: strong

module Telnyx
  module Models
    module AI
      class BucketIDs < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::BucketIDs, Telnyx::Internal::AnyHash)
          end

        # List of
        # [embedded storage buckets](https://developers.telnyx.com/api-reference/embeddings/embed-documents)
        # to use for retrieval-augmented generation. Multiple buckets can be searched
        # through a single retrieval tool: list them all here. An assistant allows only
        # one tool of type `retrieval` (HTTP 400 with error code 10015 otherwise), so a
        # per-language or per-topic knowledge base is added by appending its bucket id to
        # this array, not by attaching a second retrieval tool.
        sig { returns(T::Array[String]) }
        attr_accessor :bucket_ids

        # The maximum number of results to retrieve as context for the language model.
        sig { returns(T.nilable(Integer)) }
        attr_reader :max_num_results

        sig { params(max_num_results: Integer).void }
        attr_writer :max_num_results

        sig do
          params(
            bucket_ids: T::Array[String],
            max_num_results: Integer
          ).returns(T.attached_class)
        end
        def self.new(
          # List of
          # [embedded storage buckets](https://developers.telnyx.com/api-reference/embeddings/embed-documents)
          # to use for retrieval-augmented generation. Multiple buckets can be searched
          # through a single retrieval tool: list them all here. An assistant allows only
          # one tool of type `retrieval` (HTTP 400 with error code 10015 otherwise), so a
          # per-language or per-topic knowledge base is added by appending its bucket id to
          # this array, not by attaching a second retrieval tool.
          bucket_ids:,
          # The maximum number of results to retrieve as context for the language model.
          max_num_results: nil
        )
        end

        sig do
          override.returns(
            { bucket_ids: T::Array[String], max_num_results: Integer }
          )
        end
        def to_hash
        end
      end
    end
  end
end
