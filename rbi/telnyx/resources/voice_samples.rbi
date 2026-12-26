# typed: strong

module Telnyx
  module Resources
    # Store reusable reference recordings and clone them with any voice clone provider
    # and model.
    class VoiceSamples
      # Stores a reference recording that can seed voice clones for any provider and
      # model. Supported formats: WAV, MP3, FLAC, OGG, M4A. Maximum file size: 20MB. The
      # audio is converted to 24 kHz mono WAV and trimmed to 60 seconds; each clone
      # derives its own cut from it.
      sig do
        params(
          audio_file: Telnyx::Internal::FileInput,
          language: String,
          name: String,
          ref_text: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::VoiceSampleResponse)
      end
      def create(
        # Reference audio file. Supported formats: WAV, MP3, FLAC, OGG, M4A. Maximum size:
        # 20MB. Trimmed to 60 seconds.
        audio_file:,
        # ISO 639-1 language spoken in the sample (for example `en` or `ar`). Must be
        # supported by at least one voice clone model. A regional code such as `en-US` is
        # stored as its base code (`en`); each voice clone maps it to its model's form.
        language:,
        # Name of the voice sample. Must not be blank and must be unique per organization.
        name:,
        # Optional exact transcript of the uploaded audio.
        ref_text: nil,
        request_options: {}
      )
      end

      # Returns a single voice sample by ID.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::VoiceSampleResponse)
      end
      def retrieve(
        # The voice sample UUID.
        id,
        request_options: {}
      )
      end

      # Returns a paginated list of voice samples for the authenticated organization.
      sig do
        params(
          filter_name: String,
          page_number: Integer,
          page_size: Integer,
          sort: Telnyx::VoiceSampleListParams::Sort::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[Telnyx::VoiceSampleData]
        )
      end
      def list(
        # Case-insensitive substring filter on the name field.
        filter_name: nil,
        # Page number for pagination (1-based).
        page_number: nil,
        # Number of results per page.
        page_size: nil,
        # Sort order. Prefix with `-` for descending. Defaults to `-created_at`.
        sort: nil,
        request_options: {}
      )
      end

      # Deletes the voice sample and its stored audio. Voice clones created from it keep
      # working; their `voice_sample_id` becomes `null`. If the audio cannot be deleted,
      # nothing is deleted and the request can be retried.
      sig do
        params(id: String, request_options: Telnyx::RequestOptions::OrHash).void
      end
      def delete(
        # The voice sample UUID.
        id,
        request_options: {}
      )
      end

      # Turns an existing uploaded voice clone's stored audio into a reusable voice
      # sample and links the clone to it. The audio is the clone's processed copy (often
      # 10 seconds), so the sample has `source: clone`.
      sig do
        params(
          voice_clone_id: String,
          language: String,
          name: String,
          ref_text: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::VoiceSampleResponse)
      end
      def from_clone(
        # UUID of an uploaded voice clone of this organization.
        voice_clone_id:,
        # ISO 639-1 language of the audio. Defaults to the clone's language; required when
        # the clone's language is `auto` or unset.
        language: nil,
        # Name of the voice sample. Must be unique per organization. Defaults to the
        # clone's name.
        name: nil,
        # Optional exact transcript of the clone's stored audio.
        ref_text: nil,
        request_options: {}
      )
      end

      # Downloads the stored master recording (24 kHz mono WAV, at most 60 seconds).
      # With `model_id`, returns the exact cut a voice clone with that model would use
      # instead.
      sig do
        params(
          id: String,
          language: String,
          model_id: Telnyx::VoiceSampleRetrieveAudioParams::ModelID::OrSymbol,
          provider: Telnyx::VoiceSampleRetrieveAudioParams::Provider::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(StringIO)
      end
      def retrieve_audio(
        # The voice sample UUID.
        id,
        # Clone language to check against the target model, as on
        # `POST /voice_clones/from_sample`. Defaults to the voice sample's language,
        # mapped to the model's language code. A language the model doesn't support
        # returns `422` with `source.pointer` `/language`. On `/audio`, ignored without
        # `model_id`.
        language: nil,
        # Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`,
        # `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble` with `Pro`,
        # `Turbo`, or `Urdu`. Any other pair returns `422`. On `/reference`, defaults to
        # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`. On `/audio`, omit
        # it to download the full stored recording.
        model_id: nil,
        # Provider of the target model. Defaults to `telnyx`.
        provider: nil,
        request_options: {}
      )
      end

      # Returns the cut a voice clone with this model would use (listen to it with
      # `GET /voice_samples/{id}/audio`, passing the `provider` and `model_id` returned
      # here and the same `language`; without `model_id`, `/audio` returns the full
      # recording instead) and, for models that use a transcript (Qwen3TTS, Bayan), the
      # transcript of that cut. Listen, fix the text if needed, and pass it as
      # `ref_text` to `POST /voice_clones/from_sample`.
      sig do
        params(
          id: String,
          language: String,
          model_id:
            Telnyx::VoiceSampleRetrieveReferenceParams::ModelID::OrSymbol,
          provider:
            Telnyx::VoiceSampleRetrieveReferenceParams::Provider::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::VoiceSampleRetrieveReferenceResponse)
      end
      def retrieve_reference(
        # The voice sample UUID.
        id,
        # Clone language to check against the target model, as on
        # `POST /voice_clones/from_sample`. Defaults to the voice sample's language,
        # mapped to the model's language code. A language the model doesn't support
        # returns `422` with `source.pointer` `/language`. On `/audio`, ignored without
        # `model_id`.
        language: nil,
        # Target voice clone model. Must match `provider`: `telnyx` with `Qwen3TTS`,
        # `Ultra`, or `Bayan`; `minimax` with `speech-2.8-turbo`; `resemble` with `Pro`,
        # `Turbo`, or `Urdu`. Any other pair returns `422`. On `/reference`, defaults to
        # `Qwen3TTS` for `telnyx` or `speech-2.8-turbo` for `minimax`. On `/audio`, omit
        # it to download the full stored recording.
        model_id: nil,
        # Provider of the target model. Defaults to `telnyx`.
        provider: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Telnyx::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
