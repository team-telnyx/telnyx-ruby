# frozen_string_literal: true

module Telnyx
  module Resources
    # Capture and manage voice identities as clones for use in text-to-speech
    # synthesis.
    class VoiceClones
      # Creates a new voice clone by capturing the voice identity of an existing voice
      # design. The clone can then be used for text-to-speech synthesis.
      #
      # @overload create(voice_clone_request:, request_options: {})
      #
      # @param voice_clone_request [Telnyx::Models::VoiceCloneCreateParams::VoiceCloneRequest::TelnyxDesignClone, Telnyx::Models::VoiceCloneCreateParams::VoiceCloneRequest::MinimaxDesignClone] Request body for creating a voice clone from an existing voice design.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::VoiceCloneResponse]
      #
      # @see Telnyx::Models::VoiceCloneCreateParams
      def create(params)
        parsed, options = Telnyx::VoiceCloneCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "voice_clones",
          body: parsed[:voice_clone_request],
          model: Telnyx::VoiceCloneResponse,
          options: options
        )
      end

      # Updates the name, language, or gender of a voice clone.
      #
      # @overload update(id, name:, gender: nil, language: nil, request_options: {})
      #
      # @param id [String] The voice clone UUID.
      #
      # @param name [String] New name for the voice clone.
      #
      # @param gender [Symbol, Telnyx::Models::VoiceCloneUpdateParams::Gender] Updated gender for the voice clone.
      #
      # @param language [String] Updated ISO 639-1 language code or `auto`.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::VoiceCloneResponse]
      #
      # @see Telnyx::Models::VoiceCloneUpdateParams
      def update(id, params)
        parsed, options = Telnyx::VoiceCloneUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["voice_clones/%1$s", id],
          body: parsed,
          model: Telnyx::VoiceCloneResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::VoiceCloneListParams} for more details.
      #
      # Returns a paginated list of voice clones belonging to the authenticated account.
      #
      # @overload list(filter_importable: nil, filter_model_id: nil, filter_name: nil, filter_provider: nil, filter_voice_sample_id: nil, page_number: nil, page_size: nil, sort: nil, request_options: {})
      #
      # @param filter_importable [Boolean] When `true`, only voice clones that `POST /voice_samples/from_clone` accepts: up
      #
      # @param filter_model_id [Symbol, Telnyx::Models::VoiceCloneListParams::FilterModelID] Filter by TTS model. Case-insensitive.
      #
      # @param filter_name [String] Case-insensitive substring filter on the name field.
      #
      # @param filter_provider [Symbol, Telnyx::Models::VoiceCloneListParams::FilterProvider] Filter by voice synthesis provider. Case-insensitive.
      #
      # @param filter_voice_sample_id [String] Only voice clones created from, or turned into, this voice sample. A malformed I
      #
      # @param page_number [Integer] Page number for pagination (1-based).
      #
      # @param page_size [Integer] Number of results per page.
      #
      # @param sort [Symbol, Telnyx::Models::VoiceCloneListParams::Sort] Sort order. Prefix with `-` for descending. Defaults to `-created_at`.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::VoiceCloneData>]
      #
      # @see Telnyx::Models::VoiceCloneListParams
      def list(params = {})
        parsed, options = Telnyx::VoiceCloneListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "voice_clones",
          query: query.transform_keys(
            filter_importable: "filter[importable]",
            filter_model_id: "filter[model_id]",
            filter_name: "filter[name]",
            filter_provider: "filter[provider]",
            filter_voice_sample_id: "filter[voice_sample_id]",
            page_number: "page[number]",
            page_size: "page[size]"
          ),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::VoiceCloneData,
          options: options
        )
      end

      # Permanently deletes a voice clone. This action cannot be undone.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] The voice clone UUID.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Telnyx::Models::VoiceCloneDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["voice_clones/%1$s", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::VoiceCloneCreateFromUploadParams} for more details.
      #
      # Creates a new voice clone by uploading an audio file directly. Supported
      # formats: WAV, MP3, FLAC, OGG, M4A. Maximum file size: 20MB. Reference audio is
      # trimmed per model: Qwen3TTS, Bayan, and Resemble use the first 10 seconds, Ultra
      # uses up to 60 seconds, and Minimax accepts 10 seconds to 5 minutes. Ultra clones
      # return `202` with status `pending`; all other models return `201` with status
      # `active`. Bayan clones require `ref_text` (the exact transcript of the reference
      # audio) and support `ar` (default) and `en` only. Resemble clones
      # (`provider: resemble`) take `model_id` `Pro`, `Turbo`, or `Urdu`.
      #
      # @overload create_from_upload(voice_clone_upload_request:, request_options: {})
      #
      # @param voice_clone_upload_request [Telnyx::Models::VoiceCloneCreateFromUploadParams::VoiceCloneUploadRequest::TelnyxQwen3TtsClone, Telnyx::Models::VoiceCloneCreateFromUploadParams::VoiceCloneUploadRequest::TelnyxUltraClone, Telnyx::Models::VoiceCloneCreateFromUploadParams::VoiceCloneUploadRequest::TelnyxBayanClone, Telnyx::Models::VoiceCloneCreateFromUploadParams::VoiceCloneUploadRequest::MinimaxClone, Telnyx::Models::VoiceCloneCreateFromUploadParams::VoiceCloneUploadRequest::ResembleClone] Multipart form data for creating a voice clone from a direct audio upload. Maxim
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::VoiceCloneResponse]
      #
      # @see Telnyx::Models::VoiceCloneCreateFromUploadParams
      def create_from_upload(params)
        parsed, options = Telnyx::VoiceCloneCreateFromUploadParams.dump_request(params)
        @client.request(
          method: :post,
          path: "voice_clones/from_upload",
          headers: {"content-type" => "multipart/form-data"},
          body: parsed[:voice_clone_upload_request],
          model: Telnyx::VoiceCloneResponse,
          options: options
        )
      end

      # Downloads the WAV audio sample that was used to create the voice clone.
      #
      # @overload download_sample(id, request_options: {})
      #
      # @param id [String] The voice clone UUID.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [StringIO]
      #
      # @see Telnyx::Models::VoiceCloneDownloadSampleParams
      def download_sample(id, params = {})
        @client.request(
          method: :get,
          path: ["voice_clones/%1$s/sample", id],
          headers: {"accept" => "audio/wav"},
          model: StringIO,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::VoiceCloneFromSampleParams} for more details.
      #
      # Clones a stored voice sample with any provider and model. The sample is cut per
      # model: 10 seconds, cut at a pause for Qwen3TTS, Bayan, and Resemble; up to 60
      # seconds for Ultra; as is for Minimax. For models that use a transcript
      # (Qwen3TTS, Bayan), `ref_text` is transcribed from that exact cut unless given.
      # Automatic transcription is available only in US data locality; elsewhere, Bayan
      # clones require `ref_text`. Preview the cut and its transcript with
      # `GET /voice_samples/{id}/reference`. Ultra clones return `202` with status
      # `pending`; all other models return `201` with status `active`.
      #
      # @overload from_sample(name:, voice_sample_id:, gender: nil, label: nil, language: nil, model_id: nil, provider: nil, ref_text: nil, request_options: {})
      #
      # @param name [String] Name for the voice clone. Must not be blank and must be unique per organization
      #
      # @param voice_sample_id [String] UUID of the voice sample to clone from.
      #
      # @param gender [Symbol, Telnyx::Models::VoiceCloneFromSampleParams::Gender] Gender of the voice clone.
      #
      # @param label [String] Optional custom label describing the voice style.
      #
      # @param language [String] Clone language. Defaults to the voice sample's language, mapped to the model's l
      #
      # @param model_id [Symbol, Telnyx::Models::VoiceCloneFromSampleParams::ModelID] Model to clone with. Valid `provider` and `model_id` pairs: `telnyx` with `Qwen3
      #
      # @param provider [Symbol, Telnyx::Models::VoiceCloneFromSampleParams::Provider] Voice clone provider. Defaults to `telnyx`.
      #
      # @param ref_text [String] Exact transcript of this model's cut, overriding the automatic one. Preview the
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::VoiceCloneResponse]
      #
      # @see Telnyx::Models::VoiceCloneFromSampleParams
      def from_sample(params)
        parsed, options = Telnyx::VoiceCloneFromSampleParams.dump_request(params)
        @client.request(
          method: :post,
          path: "voice_clones/from_sample",
          body: parsed,
          model: Telnyx::VoiceCloneResponse,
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
