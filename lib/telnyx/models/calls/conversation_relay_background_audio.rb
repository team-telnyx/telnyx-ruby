# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      # Background audio that Conversation Relay loops under the relay session. It
      # starts with the session and stops when the session ends, so no `playback_stop`
      # command is needed. `volume` applies to `predefined_media` only. An unrecognized
      # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
      # URL, plays silence without returning an error. This is the same setting as the
      # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
      # attributes; see
      # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
      module ConversationRelayBackgroundAudio
        extend Telnyx::Internal::Type::Union

        variant -> { Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia }

        variant -> { Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL }

        variant -> { Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName }

        class PredefinedMedia < Telnyx::Internal::Type::BaseModel
          # @!attribute type
          #   Select from predefined media options.
          #
          #   @return [Symbol, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Type]
          required :type, enum: -> { Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Type }

          # @!attribute value
          #   The predefined media to use. `silence` plays no background audio.
          #
          #   @return [Symbol, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value]
          required :value, enum: -> { Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value }

          # @!attribute volume
          #   Volume level for the predefined background audio, from 0.0 to 1.0 in 0.1
          #   increments. `0.0` plays silence.
          #
          #   @return [Float, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume, nil]
          optional :volume, enum: -> { Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume }

          # @!method initialize(type:, value:, volume: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia} for
          #   more details.
          #
          #   @param type [Symbol, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Type] Select from predefined media options.
          #
          #   @param value [Symbol, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value] The predefined media to use. `silence` plays no background audio.
          #
          #   @param volume [Float, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume] Volume level for the predefined background audio, from 0.0 to 1.0 in 0.1 increme

          # Select from predefined media options.
          #
          # @see Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia#type
          module Type
            extend Telnyx::Internal::Type::Enum

            PREDEFINED_MEDIA = :predefined_media

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The predefined media to use. `silence` plays no background audio.
          #
          # @see Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia#value
          module Value
            extend Telnyx::Internal::Type::Enum

            OFFICE = :office
            SILENCE = :silence

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Volume level for the predefined background audio, from 0.0 to 1.0 in 0.1
          # increments. `0.0` plays silence.
          #
          # @see Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia#volume
          module Volume
            extend Telnyx::Internal::Type::Enum

            VOLUME_0 = 0
            VOLUME_0_1 = 0.1
            VOLUME_0_2 = 0.2
            VOLUME_0_3 = 0.3
            VOLUME_0_4 = 0.4
            VOLUME_0_5 = 0.5
            VOLUME_0_6 = 0.6
            VOLUME_0_7 = 0.7
            VOLUME_0_8 = 0.8
            VOLUME_0_9 = 0.9
            VOLUME_1 = 1

            # @!method self.values
            #   @return [Array<Float>]
          end
        end

        class MediaURL < Telnyx::Internal::Type::BaseModel
          # @!attribute type
          #   Provide a direct URL to an audio file. The audio loops during the relay session.
          #
          #   @return [Symbol, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL::Type]
          required :type, enum: -> { Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::Type }

          # @!attribute value
          #   Absolute HTTP(S) URL of an MP3 or WAV file.
          #
          #   @return [String]
          required :value, String

          # @!method initialize(type:, value:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL} for more
          #   details.
          #
          #   @param type [Symbol, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL::Type] Provide a direct URL to an audio file. The audio loops during the relay session.
          #
          #   @param value [String] Absolute HTTP(S) URL of an MP3 or WAV file.

          # Provide a direct URL to an audio file. The audio loops during the relay session.
          #
          # @see Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL#type
          module Type
            extend Telnyx::Internal::Type::Enum

            MEDIA_URL = :media_url

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class MediaName < Telnyx::Internal::Type::BaseModel
          # @!attribute type
          #   Reference a previously uploaded media by its name from Telnyx Media Storage.
          #
          #   @return [Symbol, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName::Type]
          required :type, enum: -> { Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::Type }

          # @!attribute value
          #   The `media_name` of a media asset created with the
          #   [Media Storage API](/api-reference/media-storage-api/upload-media). The audio
          #   loops during the relay session.
          #
          #   @return [String]
          required :value, String

          # @!method initialize(type:, value:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName} for more
          #   details.
          #
          #   @param type [Symbol, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName::Type] Reference a previously uploaded media by its name from Telnyx Media Storage.
          #
          #   @param value [String] The `media_name` of a media asset created with the [Media Storage API](/api-refe

          # Reference a previously uploaded media by its name from Telnyx Media Storage.
          #
          # @see Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName#type
          module Type
            extend Telnyx::Internal::Type::Enum

            MEDIA_NAME = :media_name

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName)]
      end
    end
  end
end
