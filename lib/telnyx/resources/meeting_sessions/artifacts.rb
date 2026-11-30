# frozen_string_literal: true

module Telnyx
  module Resources
    class MeetingSessions
      # Create and retrieve asynchronous summaries and action-item artifacts.
      class Artifacts
        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::MeetingSessions::ArtifactCreateParams} for more details.
        #
        # Requests asynchronous generation of one artifact: `summary`, `action_items`,
        # `decisions`, `topics`, `open_questions`, or `custom`. Each request produces one
        # artifact. `custom` is answered from a `prompt` you supply, which is required for
        # `custom` and rejected on the five named types. Generation requires transcript
        # content. Input is limited to 10,000 segments and 1,000,000 UTF-8 bytes including
        # segment text, speaker labels, timestamps, and sequence numbers. An oversized
        # transcript returns 409 invalid_state before an artifact is created; it is not
        # silently truncated. Model context limits can still cause an accepted artifact to
        # fail. **Not idempotent, and every call is billed**: each request is a separate
        # inference run, so a retry or a duplicate POST produces a second artifact and a
        # second charge. Guard the call rather than relying on the service to collapse it.
        # The automatic `summarize_on_end` attempt is billed on the same basis. After the
        # transcript has been deleted with DELETE /meeting_sessions/{id}/transcript, this
        # operation returns 409 transcript_deleted; artifacts generated earlier remain
        # readable.
        #
        # @overload create(id, body:, request_options: {})
        #
        # @param id [String] Unique identifier for the meeting session.
        #
        # @param body [Telnyx::Models::MeetingSessions::ArtifactCreateParams::Body::NamedArtifact, Telnyx::Models::MeetingSessions::ArtifactCreateParams::Body::CustomArtifact] One of two shapes: a named type on its own, or `custom` with the prompt it answe
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::MeetingSessions::MeetingSessionArtifactResponse]
        #
        # @see Telnyx::Models::MeetingSessions::ArtifactCreateParams
        def create(id, params)
          parsed, options = Telnyx::MeetingSessions::ArtifactCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["meeting_sessions/%1$s/artifacts", id],
            body: parsed[:body],
            model: Telnyx::MeetingSessions::MeetingSessionArtifactResponse,
            options: options
          )
        end

        # Retrieves a single meeting session artifact by ID.
        #
        # @overload retrieve(artifact_id, id:, request_options: {})
        #
        # @param artifact_id [String] Unique identifier for a meeting session artifact.
        #
        # @param id [String] Unique identifier for the meeting session.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::MeetingSessions::MeetingSessionArtifactResponse]
        #
        # @see Telnyx::Models::MeetingSessions::ArtifactRetrieveParams
        def retrieve(artifact_id, params)
          parsed, options = Telnyx::MeetingSessions::ArtifactRetrieveParams.dump_request(params)
          id =
            parsed.delete(:id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :get,
            path: ["meeting_sessions/%1$s/artifacts/%2$s", id, artifact_id],
            model: Telnyx::MeetingSessions::MeetingSessionArtifactResponse,
            options: options
          )
        end

        # Returns a list of artifacts for a meeting session.
        #
        # @overload list(id, request_options: {})
        #
        # @param id [String] Unique identifier for the meeting session.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::MeetingSessions::ArtifactListResponse]
        #
        # @see Telnyx::Models::MeetingSessions::ArtifactListParams
        def list(id, params = {})
          @client.request(
            method: :get,
            path: ["meeting_sessions/%1$s/artifacts", id],
            model: Telnyx::Models::MeetingSessions::ArtifactListResponse,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
