# frozen_string_literal: true

module Telnyx
  module Resources
    # Store reusable reference recordings and clone them with any voice clone provider
    # and model.
    class VoiceSamples
      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::VoiceSampleCreateParams} for more details.
      #
      # Stores a reference recording that can seed voice clones for any provider and
      # model. Supported formats: WAV, MP3, FLAC, OGG, M4A. Maximum file size: 20MB. The
      # audio is converted to 24 kHz mono WAV and trimmed to 60 seconds; each clone
      # derives its own cut from it.
      #
      # @overload create(audio_file:, language:, name:, ref_text: nil, request_options: {})
      #
      # @param audio_file [Pathname, StringIO, IO, String, Telnyx::FilePart] Reference audio file. Supported formats: WAV, MP3, FLAC, OGG, M4A. Maximum size:
      #
      # @param language [String] ISO 639-1 language spoken in the sample (for example `en` or `ar`). Must be supp
      #
      # @param name [String] Name of the voice sample. Must not be blank and must be unique per organization.
      #
      # @param ref_text [String] Optional exact transcript of the uploaded audio.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::VoiceSampleResponse]
      #
      # @see Telnyx::Models::VoiceSampleCreateParams
      def create(params)
        parsed, options = Telnyx::VoiceSampleCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "voice_samples",
          headers: {"content-type" => "multipart/form-data"},
          body: parsed,
          model: Telnyx::VoiceSampleResponse,
          options: options
        )
      end

      # Returns a single voice sample by ID.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] The voice sample UUID.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::VoiceSampleResponse]
      #
      # @see Telnyx::Models::VoiceSampleRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["voice_samples/%1$s", id],
          model: Telnyx::VoiceSampleResponse,
          options: params[:request_options]
        )
      end

      # Returns a paginated list of voice samples for the authenticated organization.
      #
      # @overload list(filter_name: nil, page_number: nil, page_size: nil, sort: nil, request_options: {})
      #
      # @param filter_name [String] Case-insensitive substring filter on the name field.
      #
      # @param page_number [Integer] Page number for pagination (1-based).
      #
      # @param page_size [Integer] Number of results per page.
      #
      # @param sort [Symbol, Telnyx::Models::VoiceSampleListParams::Sort] Sort order. Prefix with `-` for descending. Defaults to `-created_at`.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::VoiceSampleData>]
      #
      # @see Telnyx::Models::VoiceSampleListParams
      def list(params = {})
        parsed, options = Telnyx::VoiceSampleListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "voice_samples",
          query: query.transform_keys(
            filter_name: "filter[name]",
            page_number: "page[number]",
            page_size: "page[size]"
          ),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::VoiceSampleData,
          options: options
        )
      end

      # Deletes the voice sample and its stored audio. Voice clones created from it keep
      # working; their `voice_sample_id` becomes `null`. If the audio cannot be deleted,
      # nothing is deleted and the request can be retried.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] The voice sample UUID.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Telnyx::Models::VoiceSampleDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["voice_samples/%1$s", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::VoiceSampleFromCloneParams} for more details.
      #
      # Turns an existing uploaded voice clone's stored audio into a reusable voice
      # sample and links the clone to it. The audio is the clone's processed copy (often
      # 10 seconds), so the sample has `source: clone`.
      #
      # @overload from_clone(voice_clone_id:, language: nil, name: nil, ref_text: nil, request_options: {})
      #
      # @param voice_clone_id [String] UUID of an uploaded voice clone of this organization.
      #
      # @param language [String] ISO 639-1 language of the audio. Defaults to the clone's language; required when
      #
      # @param name [String] Name of the voice sample. Must be unique per organization. Defaults to the clone
      #
      # @param ref_text [String] Optional exact transcript of the clone's stored audio.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::VoiceSampleResponse]
      #
      # @see Telnyx::Models::VoiceSampleFromCloneParams
      def from_clone(params)
        parsed, options = Telnyx::VoiceSampleFromCloneParams.dump_request(params)
        @client.request(
          method: :post,
          path: "voice_samples/from_clone",
          body: parsed,
          model: Telnyx::VoiceSampleResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::VoiceSampleRetrieveAudioParams} for more details.
      #
      # Downloads the stored master recording (24 kHz mono WAV, at most 60 seconds).
      # With `model_id`, returns the exact cut a voice clone with that model would use
      # instead.
      #
      # @overload retrieve_audio(id, language: nil, model_id: nil, provider: nil, request_options: {})
      #
      # @param id [String] The voice sample UUID.
      #
      # @param language [String] Clone language to check against the target model, as on `POST /voice_clones/from
      #
      # @param model_id [Symbol, Telnyx::Models::VoiceSampleRetrieveAudioParams::ModelID] Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`, `Ultr
      #
      # @param provider [Symbol, Telnyx::Models::VoiceSampleRetrieveAudioParams::Provider] Provider of the target model. Defaults to `telnyx`.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [StringIO]
      #
      # @see Telnyx::Models::VoiceSampleRetrieveAudioParams
      def retrieve_audio(id, params = {})
        parsed, options = Telnyx::VoiceSampleRetrieveAudioParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["voice_samples/%1$s/audio", id],
          query: query,
          headers: {"accept" => "audio/wav"},
          model: StringIO,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::VoiceSampleRetrieveReferenceParams} for more details.
      #
      # Returns the cut a voice clone with this model would use (listen to it with
      # `GET /voice_samples/{id}/audio`, passing the `provider` and `model_id` returned
      # here and the same `language`; without `model_id`, `/audio` returns the full
      # recording instead) and, for models that use a transcript (Qwen3TTS, Bayan), the
      # transcript of that cut. Listen, fix the text if needed, and pass it as
      # `ref_text` to `POST /voice_clones/from_sample`.
      #
      # @overload retrieve_reference(id, language: nil, model_id: nil, provider: nil, request_options: {})
      #
      # @param id [String] The voice sample UUID.
      #
      # @param language [String] Clone language to check against the target model, as on `POST /voice_clones/from
      #
      # @param model_id [Symbol, Telnyx::Models::VoiceSampleRetrieveReferenceParams::ModelID] Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`, `Ultr
      #
      # @param provider [Symbol, Telnyx::Models::VoiceSampleRetrieveReferenceParams::Provider] Provider of the target model. Defaults to `telnyx`.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::VoiceSampleRetrieveReferenceResponse]
      #
      # @see Telnyx::Models::VoiceSampleRetrieveReferenceParams
      def retrieve_reference(id, params = {})
        parsed, options = Telnyx::VoiceSampleRetrieveReferenceParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["voice_samples/%1$s/reference", id],
          query: query,
          model: Telnyx::Models::VoiceSampleRetrieveReferenceResponse,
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
