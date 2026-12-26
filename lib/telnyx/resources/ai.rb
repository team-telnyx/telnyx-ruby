# frozen_string_literal: true

module Telnyx
  module Resources
    class AI
      # Configure AI assistant specifications
      # @return [Telnyx::Resources::AI::Assistants]
      attr_reader :assistants

      # @return [Telnyx::Resources::AI::Audio]
      attr_reader :audio

      # @return [Telnyx::Resources::AI::Chat]
      attr_reader :chat

      # Identify common themes and patterns in your embedded documents
      # @return [Telnyx::Resources::AI::Clusters]
      attr_reader :clusters

      # Create and manage logical collections of your Telnyx data, tune retrieval
      # settings, manage sources, and run collection-scoped semantic search.
      # @return [Telnyx::Resources::AI::Collections]
      attr_reader :collections

      # Manage historical AI assistant conversations
      # @return [Telnyx::Resources::AI::Conversations]
      attr_reader :conversations

      # Embed documents and perform text searches
      # @return [Telnyx::Resources::AI::Embeddings]
      attr_reader :embeddings

      # @return [Telnyx::Resources::AI::Integrations]
      attr_reader :integrations

      # @return [Telnyx::Resources::AI::McpServers]
      attr_reader :mcp_servers

      # @return [Telnyx::Resources::AI::Missions]
      attr_reader :missions

      # @return [Telnyx::Resources::AI::OpenAI]
      attr_reader :openai

      # Configure AI assistant specifications
      # @return [Telnyx::Resources::AI::Tools]
      attr_reader :tools

      # @return [Telnyx::Resources::AI::Anthropic]
      attr_reader :anthropic

      # @return [Telnyx::Resources::AI::Knowledge]
      attr_reader :knowledge

      # @return [Telnyx::Resources::AI::Typesafe]
      attr_reader :typesafe

      # @return [Telnyx::Resources::AI::Memory]
      attr_reader :memory

      # Create and manage real-time AI avatars
      # @return [Telnyx::Resources::AI::Avatars]
      attr_reader :avatars

      # @return [Telnyx::Resources::AI::Tests]
      attr_reader :tests

      # @return [Telnyx::Resources::AI::Sandboxes]
      attr_reader :sandboxes

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::AIRetrieveConversationHistoriesParams} for more details.
      #
      # Performs semantic vector search across conversation history records.
      #
      # **How it works:**
      #
      # 1. The query text is embedded into a 1024-dimensional vector using the
      #    multilingual-e5-large model.
      # 2. The vector is compared against indexed record chunks using semantic
      #    similarity search.
      # 3. When no region is specified, all regions are queried in parallel (fan-out)
      #    and results are merged by score.
      # 4. Results are ranked by similarity score (descending) and paginated via
      #    `page[number]` / `page[size]`.
      #
      # **Authentication:** Requires a Telnyx API key via `Authorization: Bearer <key>`.
      # Results are automatically scoped to the caller's organization —
      # `organization_id` is injected from the auth token and cannot be overridden.
      #
      # **Chunking:** Records are split into chunks of up to 480 tokens with 64-token
      # overlap at ingestion time. Each search result represents a single chunk, with
      # `chunk_index` and `chunk_total` indicating its position within the original
      # record.
      #
      # **Filtering:** Use `filter[field][operator]=value` query parameters to narrow
      # results before vector search.
      #
      # Top-level filterable fields: `user_id`, `region`, `record_id`,
      # `record_created_at`, `ingested_at`, `retention`
      #
      # Note: `retention` is filter-only — it can be used to narrow results but is not
      # returned in the response body.
      #
      # Metadata fields: any field not in the list above is resolved to
      # `data.metadata.<field>` (e.g., `filter[language]=en` →
      # `data.metadata.language`).
      #
      # Supported filter operators:
      #
      # - `eq` — exact match (default when no operator specified)
      # - `in` — match any of comma-separated values
      # - `gte`, `gt`, `lte`, `lt` — range comparisons (useful for date filtering)
      # - `contains` — wildcard substring match
      #
      # **Examples:**
      #
      # - `GET /v2/ai/conversation_histories?q=billing+issue&page[size]=10`
      # - `GET /v2/ai/conversation_histories?q=setup+guide&region=USA&min_score=0.5`
      # - `GET /v2/ai/conversation_histories?q=refund&filter[record_created_at][gte]=2026-01-01T00:00:00Z`
      # - `GET /v2/ai/conversation_histories?q=outage&filter[region][in]=USA,DEU`
      # - `GET /v2/ai/conversation_histories?q=hold+time&filter[language]=en`
      #
      # @overload retrieve_conversation_histories(q:, filter_ingested_at_gte: nil, filter_ingested_at_lte: nil, filter_record_created_at_gte: nil, filter_record_created_at_lte: nil, filter_record_id: nil, filter_region_in: nil, filter_retention: nil, filter_user_id: nil, min_score: nil, page_number: nil, page_size: nil, region: nil, request_options: {})
      #
      # @param q [String] Natural language search query. The text is embedded into a 1024-dimensional vect
      #
      # @param filter_ingested_at_gte [Time] Only include records ingested (chunked, embedded, and indexed) on or after this
      #
      # @param filter_ingested_at_lte [Time] Only include records ingested (chunked, embedded, and indexed) on or before this
      #
      # @param filter_record_created_at_gte [Time] Only include records whose original creation time is on or after this ISO 8601 t
      #
      # @param filter_record_created_at_lte [Time] Only include records whose original creation time is on or before this ISO 8601
      #
      # @param filter_record_id [String] Filter to chunks belonging to a specific parent record (exact match).
      #
      # @param filter_region_in [String] Filter by the region stored on the record. Comma-separated to match multiple reg
      #
      # @param filter_retention [String] Filter by retention policy (exact match). Filter-only: not returned in the respo
      #
      # @param filter_user_id [String] Filter to records owned by a specific user (exact match).
      #
      # @param min_score [Float] Minimum cosine similarity score threshold (0.0 to 1.0). Results below this thres
      #
      # @param page_number [Integer] Page number to return (1-based). Defaults to 1.
      #
      # @param page_size [Integer] Number of results per page. Defaults to 20, maximum 100.
      #
      # @param region [Symbol, Telnyx::Models::AIRetrieveConversationHistoriesParams::Region] Restrict search to a specific region. When omitted, all regions are queried in p
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::AIRetrieveConversationHistoriesResponse>]
      #
      # @see Telnyx::Models::AIRetrieveConversationHistoriesParams
      def retrieve_conversation_histories(params)
        parsed, options = Telnyx::AIRetrieveConversationHistoriesParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "ai/conversation_histories",
          query: query.transform_keys(
            filter_ingested_at_gte: "filter[ingested_at][gte]",
            filter_ingested_at_lte: "filter[ingested_at][lte]",
            filter_record_created_at_gte: "filter[record_created_at][gte]",
            filter_record_created_at_lte: "filter[record_created_at][lte]",
            filter_record_id: "filter[record_id]",
            filter_region_in: "filter[region][in]",
            filter_retention: "filter[retention]",
            filter_user_id: "filter[user_id]",
            page_number: "page[number]",
            page_size: "page[size]"
          ),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::Models::AIRetrieveConversationHistoriesResponse,
          options: options
        )
      end

      # Tells you whether Sandboxes is enabled for your organization. During the
      # invite-only preview, only enabled organizations can use the other Sandboxes
      # endpoints; for any other organization they answer
      # `403 sandboxes_not_whitelisted`. This endpoint answers `200` either way.
      #
      # `whitelisted: true` doesn't override the other checks: account verification,
      # quotas, and `sandboxes_disabled` or `sandbox_creation_paused` still apply.
      #
      # @overload retrieve_sandbox_access(request_options: {})
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::AIRetrieveSandboxAccessResponse]
      #
      # @see Telnyx::Models::AIRetrieveSandboxAccessParams
      def retrieve_sandbox_access(params = {})
        @client.request(
          method: :get,
          path: "ai/sandbox-access",
          model: Telnyx::Models::AIRetrieveSandboxAccessResponse,
          options: params[:request_options]
        )
      end

      # Lists the GPU types you can rent: each with the GPU counts it can be rented
      # with, the CPU, memory and disk a sandbox of that type gets per GPU, and your
      # organization's current price for it (`prices`). Types are priced per GPU per
      # minute and billed per second while a sandbox runs.
      #
      # A sandbox's `gpu.count` must be one of the type's `allowed_counts`. The largest
      # is the number of GPUs on a node of the type, so it rents the whole node; a
      # smaller count, such as `1`, rents that many of the node's GPUs. Read the count
      # from this list rather than hard-coding it. A sandbox's CPU, memory and disk are
      # the type's per-GPU defaults × its GPU count. Requesting a type or count that
      # isn't listed fails with `resources_not_allowed`.
      #
      # @overload retrieve_sandbox_gpu_types(page_number: nil, page_size: nil, request_options: {})
      #
      # @param page_number [Integer] Page number (1-based).
      #
      # @param page_size [Integer] Number of items per page (max 100).
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::AIRetrieveSandboxGPUTypesResponse]
      #
      # @see Telnyx::Models::AIRetrieveSandboxGPUTypesParams
      def retrieve_sandbox_gpu_types(params = {})
        parsed, options = Telnyx::AIRetrieveSandboxGPUTypesParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "ai/sandbox-gpu-types",
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          model: Telnyx::Models::AIRetrieveSandboxGPUTypesResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::AISummarizeParams} for more details.
      #
      # Generate a summary of a file's contents.
      #
      # Supports the following text formats:
      #
      # - PDF, HTML, txt, json, csv
      #
      # Supports the following media formats (billed for both the transcription and
      # summary):
      #
      # - flac, mp3, mp4, mpeg, mpga, m4a, ogg, wav, or webm
      # - Up to 100 MB
      #
      # @overload summarize(bucket:, filename:, system_prompt: nil, idempotency_key: nil, request_options: {})
      #
      # @param bucket [String] Body param: The name of the bucket that contains the file to be summarized.
      #
      # @param filename [String] Body param: The name of the file to be summarized.
      #
      # @param system_prompt [String] Body param: A system prompt to guide the summary generation.
      #
      # @param idempotency_key [String] Header param: Optional opaque, unquoted key for safely retrying the same logical
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::AISummarizeResponse]
      #
      # @see Telnyx::Models::AISummarizeParams
      def summarize(params)
        parsed, options = Telnyx::AISummarizeParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key"}
        @client.request(
          method: :post,
          path: "ai/summarize",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Telnyx::Models::AISummarizeResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
        @assistants = Telnyx::Resources::AI::Assistants.new(client: client)
        @audio = Telnyx::Resources::AI::Audio.new(client: client)
        @chat = Telnyx::Resources::AI::Chat.new(client: client)
        @clusters = Telnyx::Resources::AI::Clusters.new(client: client)
        @collections = Telnyx::Resources::AI::Collections.new(client: client)
        @conversations = Telnyx::Resources::AI::Conversations.new(client: client)
        @embeddings = Telnyx::Resources::AI::Embeddings.new(client: client)
        @integrations = Telnyx::Resources::AI::Integrations.new(client: client)
        @mcp_servers = Telnyx::Resources::AI::McpServers.new(client: client)
        @missions = Telnyx::Resources::AI::Missions.new(client: client)
        @openai = Telnyx::Resources::AI::OpenAI.new(client: client)
        @tools = Telnyx::Resources::AI::Tools.new(client: client)
        @anthropic = Telnyx::Resources::AI::Anthropic.new(client: client)
        @knowledge = Telnyx::Resources::AI::Knowledge.new(client: client)
        @typesafe = Telnyx::Resources::AI::Typesafe.new(client: client)
        @memory = Telnyx::Resources::AI::Memory.new(client: client)
        @avatars = Telnyx::Resources::AI::Avatars.new(client: client)
        @tests = Telnyx::Resources::AI::Tests.new(client: client)
        @sandboxes = Telnyx::Resources::AI::Sandboxes.new(client: client)
      end
    end
  end
end
