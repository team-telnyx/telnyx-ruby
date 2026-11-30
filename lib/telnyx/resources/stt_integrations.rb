# frozen_string_literal: true

module Telnyx
  module Resources
    # Register and manage speech-to-text (STT) engines you publish, and find the
    # public engines other organizations published, so an AI Assistant, TeXML, Call
    # Control or a WebSocket session can transcribe with one, using your own key for
    # it, instead of a Telnyx-integrated vendor.
    class SttIntegrations
      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::SttIntegrationCreateParams} for more details.
      #
      # Register a WebSocket speech-to-text engine. The engine starts at `status: draft`
      # and cannot serve other organizations' traffic until an admin approves it (your
      # own organization can try it with its own key meanwhile). It is
      # `visibility: private` unless you set `public`: a private engine can be used only
      # by your organization, a public one by any organization once it is `active`. See
      # the [Community STT engines guide](/docs/voice/stt/community-engines) for the
      # full review flow.
      #
      # `websocket_url` must be `wss://` with a real host; a plain `ws://` URL is
      # rejected, and so is a credential embedded in it. Callers bring their own key for
      # your engine: Telnyx stores none, so there is nothing to register here. The
      # engine needs at least one `models` entry.
      #
      # @overload create(models:, name:, websocket_url:, connect_timeout_ms: nil, contact_email: nil, data_retention_policy_url: nil, default_model: nil, documentation_url: nil, fallback_engine: nil, supported_encodings: nil, supported_sample_rates: nil, visibility: nil, request_options: {})
      #
      # @param models [Array<Telnyx::Models::CommunitySttEngineModel>] The models your engine offers, each with the languages it supports. A caller sel
      #
      # @param name [String] The engine's unique name, and how you select it: send it as the engine (the star
      #
      # @param websocket_url [String] The engine's WebSocket endpoint. Must be a `wss://` URL with a host on the publi
      #
      # @param connect_timeout_ms [Integer] How long a caller waits for your engine's WebSocket handshake before giving up.
      #
      # @param contact_email [String] Not shown on `GET /stt_integrations/discoverable`; visible only on your own engi
      #
      # @param data_retention_policy_url [String]
      #
      # @param default_model [String, nil] The model used when a call names none. Must be the `name` of one of `models`. Re
      #
      # @param documentation_url [String] An `https://` page where callers learn how to get a key for your engine and how
      #
      # @param fallback_engine [String] Stored for your own reference only — not currently read by any caller, so settin
      #
      # @param supported_encodings [Array<Symbol, Telnyx::Models::SttIntegrationCreateParams::SupportedEncoding>] Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`, `alaw
      #
      # @param supported_sample_rates [Array<Integer>] Audio sample rates (Hz) your engine accepts, from 1 to 48000. It must include `1
      #
      # @param visibility [Symbol, Telnyx::Models::CommunitySttEngineVisibility] `private`: listed only for the owning organization, and usable only by it while
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::CommunitySttEngine]
      #
      # @see Telnyx::Models::SttIntegrationCreateParams
      def create(params)
        parsed, options = Telnyx::SttIntegrationCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "stt_integrations",
          body: parsed,
          model: Telnyx::CommunitySttEngine,
          options: options
        )
      end

      # Retrieve one of your own community STT engines by ID.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] Unique identifier of the community STT engine.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::CommunitySttEngine]
      #
      # @see Telnyx::Models::SttIntegrationRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["stt_integrations/%1$s", id],
          model: Telnyx::CommunitySttEngine,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::SttIntegrationUpdateParams} for more details.
      #
      # Update one of your own community STT engines. `PATCH` behaves the same as `PUT`:
      # only the fields you send are changed. `name` cannot be changed after creation:
      # it may be sent only if it equals the engine's current name, otherwise the
      # request is rejected with a `422`. Changing `websocket_url`, any `supported_*`
      # field, `models` (including any model's `supported_languages`), `default_model`,
      # or narrowing-to-public `visibility` invalidates an existing approval — the
      # engine returns to `review_status: null` and must be re-reviewed, since what was
      # approved is no longer what's being served.
      #
      # @overload update(id, connect_timeout_ms: nil, contact_email: nil, data_retention_policy_url: nil, default_model: nil, documentation_url: nil, fallback_engine: nil, models: nil, name: nil, supported_encodings: nil, supported_sample_rates: nil, visibility: nil, websocket_url: nil, request_options: {})
      #
      # @param id [String] Unique identifier of the community STT engine.
      #
      # @param connect_timeout_ms [Integer]
      #
      # @param contact_email [String, nil] Send `null` to clear it; omit the field to leave it unchanged.
      #
      # @param data_retention_policy_url [String, nil] Send `null` to clear it; omit the field to leave it unchanged.
      #
      # @param default_model [String] The model used when a call names none. Must be the `name` of one of `models`. Re
      #
      # @param documentation_url [String, nil] An `https://` page where callers learn how to get a key for your engine and how
      #
      # @param fallback_engine [String, nil] Send `null` to clear it; omit the field to leave it unchanged.
      #
      # @param models [Array<Telnyx::Models::CommunitySttEngineModel>] The models your engine offers, each with the languages it supports. A caller sel
      #
      # @param name [String] The engine's unique name, and how you select it: send it as the engine (the star
      #
      # @param supported_encodings [Array<Symbol, Telnyx::Models::UpdateCommunitySttEngineRequest::SupportedEncoding>] Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`, `alaw
      #
      # @param supported_sample_rates [Array<Integer>] Audio sample rates (Hz) your engine accepts, from 1 to 48000. It must include `1
      #
      # @param visibility [Symbol, Telnyx::Models::CommunitySttEngineVisibility] `private`: listed only for the owning organization, and usable only by it while
      #
      # @param websocket_url [String] Must be a `wss://` URL with a host on the public internet; the same rules as whe
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::CommunitySttEngine]
      #
      # @see Telnyx::Models::SttIntegrationUpdateParams
      def update(id, params = {})
        parsed, options = Telnyx::SttIntegrationUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["stt_integrations/%1$s", id],
          body: parsed,
          model: Telnyx::CommunitySttEngine,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::SttIntegrationListParams} for more details.
      #
      # List every community STT engine your organization has registered, at any status
      # or visibility. Use `GET /stt_integrations/discoverable` instead to also see
      # other organizations' public, active engines.
      #
      # @overload list(page: nil, status: nil, visibility: nil, request_options: {})
      #
      # @param page [Telnyx::Models::SttIntegrationListParams::Page] Consolidated page parameter (deepObject style). Originally: page[size], page[num
      #
      # @param status [Symbol, Telnyx::Models::CommunitySttEngineStatus] Filter by status.
      #
      # @param visibility [Symbol, Telnyx::Models::CommunitySttEngineVisibility] Filter by visibility.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::SttIntegrationListResponse]
      #
      # @see Telnyx::Models::SttIntegrationListParams
      def list(params = {})
        parsed, options = Telnyx::SttIntegrationListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "stt_integrations",
          query: query,
          model: Telnyx::Models::SttIntegrationListResponse,
          options: options
        )
      end

      # Delete one of your own community STT engines. The engine disappears from every
      # listing and lookup and can no longer serve traffic, but its `name` stays
      # reserved for your organization: no other organization can register it, and you
      # can register it again later. An assistant or call still configured with that
      # engine name cannot use it until an engine with that name exists again.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] Unique identifier of the community STT engine.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Telnyx::Models::SttIntegrationDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["stt_integrations/%1$s", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # Pause an `active` engine so it stops serving traffic, without deleting it.
      # Owner-initiated and owner-reversible via `enable`. Only an `active` engine can
      # be disabled. While an engine is disabled, no organization can use it, including
      # other organizations if it is `public`.
      #
      # @overload disable(id, request_options: {})
      #
      # @param id [String] Unique identifier of the community STT engine.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::CommunitySttEngine]
      #
      # @see Telnyx::Models::SttIntegrationDisableParams
      def disable(id, params = {})
        @client.request(
          method: :post,
          path: ["stt_integrations/%1$s/disable", id],
          model: Telnyx::CommunitySttEngine,
          options: params[:request_options]
        )
      end

      # Resume a `disabled` engine. Only a `disabled` engine can be enabled — this
      # cannot clear a Telnyx-initiated `suspended` status (an SLA or abuse action).
      # Contact support if your engine is suspended.
      #
      # @overload enable(id, request_options: {})
      #
      # @param id [String] Unique identifier of the community STT engine.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::CommunitySttEngine]
      #
      # @see Telnyx::Models::SttIntegrationEnableParams
      def enable(id, params = {})
        @client.request(
          method: :post,
          path: ["stt_integrations/%1$s/enable", id],
          model: Telnyx::CommunitySttEngine,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::SttIntegrationReplaceParams} for more details.
      #
      # Update one of your own community STT engines. Only the fields you send are
      # changed. `name` cannot be changed after creation: it may be sent only if it
      # equals the engine's current name, otherwise the request is rejected with a
      # `422`. Changing `websocket_url`, any `supported_*` field, `models` (including
      # any model's `supported_languages`), `default_model`, or narrowing-to-public
      # `visibility` invalidates an existing approval — the engine returns to
      # `review_status: null` and must be re-reviewed, since what was approved is no
      # longer what's being served.
      #
      # @overload replace(id, connect_timeout_ms: nil, contact_email: nil, data_retention_policy_url: nil, default_model: nil, documentation_url: nil, fallback_engine: nil, models: nil, name: nil, supported_encodings: nil, supported_sample_rates: nil, visibility: nil, websocket_url: nil, request_options: {})
      #
      # @param id [String] Unique identifier of the community STT engine.
      #
      # @param connect_timeout_ms [Integer]
      #
      # @param contact_email [String, nil] Send `null` to clear it; omit the field to leave it unchanged.
      #
      # @param data_retention_policy_url [String, nil] Send `null` to clear it; omit the field to leave it unchanged.
      #
      # @param default_model [String] The model used when a call names none. Must be the `name` of one of `models`. Re
      #
      # @param documentation_url [String, nil] An `https://` page where callers learn how to get a key for your engine and how
      #
      # @param fallback_engine [String, nil] Send `null` to clear it; omit the field to leave it unchanged.
      #
      # @param models [Array<Telnyx::Models::CommunitySttEngineModel>] The models your engine offers, each with the languages it supports. A caller sel
      #
      # @param name [String] The engine's unique name, and how you select it: send it as the engine (the star
      #
      # @param supported_encodings [Array<Symbol, Telnyx::Models::UpdateCommunitySttEngineRequest::SupportedEncoding>] Audio formats your engine accepts: any of `linear16`, `linear32`, `mulaw`, `alaw
      #
      # @param supported_sample_rates [Array<Integer>] Audio sample rates (Hz) your engine accepts, from 1 to 48000. It must include `1
      #
      # @param visibility [Symbol, Telnyx::Models::CommunitySttEngineVisibility] `private`: listed only for the owning organization, and usable only by it while
      #
      # @param websocket_url [String] Must be a `wss://` URL with a host on the public internet; the same rules as whe
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::CommunitySttEngine]
      #
      # @see Telnyx::Models::SttIntegrationReplaceParams
      def replace(id, params = {})
        parsed, options = Telnyx::SttIntegrationReplaceParams.dump_request(params)
        @client.request(
          method: :put,
          path: ["stt_integrations/%1$s", id],
          body: parsed,
          model: Telnyx::CommunitySttEngine,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::SttIntegrationRetrieveDiscoverableParams} for more details.
      #
      # List every engine you own (any status or visibility), plus every other
      # organization's engine that is `visibility: public` and `status: active`. Each
      # entry is redacted to the fields needed to reference the engine — no owner
      # identifiers, contact details or review-workflow detail, even for your own rows.
      # A row with `status: active` can be used: set `transcription.model` to the row's
      # `name`, or to `<name>/<model>` for one of its models, and
      # `transcription.api_key_ref` to your own key for the engine (see its
      # `documentation_url`). Your own `draft` engine can be tried by your organization
      # only; your `disabled` and `suspended` engines are listed too, but cannot serve
      # traffic. Using another organization's engine sends your callers' audio to the
      # publisher's server, so check its `data_retention_policy_url` first. The
      # publisher can withdraw a public engine at any time (by making it private,
      # disabling or deleting it), after which calls that name it stop transcribing with
      # it.
      #
      # @overload retrieve_discoverable(page: nil, status: nil, visibility: nil, request_options: {})
      #
      # @param page [Telnyx::Models::SttIntegrationRetrieveDiscoverableParams::Page] Consolidated page parameter (deepObject style). Originally: page[size], page[num
      #
      # @param status [Symbol, Telnyx::Models::CommunitySttEngineStatus] Filter by status.
      #
      # @param visibility [Symbol, Telnyx::Models::CommunitySttEngineVisibility] Filter by visibility.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse]
      #
      # @see Telnyx::Models::SttIntegrationRetrieveDiscoverableParams
      def retrieve_discoverable(params = {})
        parsed, options = Telnyx::SttIntegrationRetrieveDiscoverableParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "stt_integrations/discoverable",
          query: query,
          model: Telnyx::Models::SttIntegrationRetrieveDiscoverableResponse,
          options: options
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
