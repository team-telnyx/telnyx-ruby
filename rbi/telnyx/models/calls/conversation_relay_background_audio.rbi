# typed: strong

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

        Variants =
          T.type_alias do
            T.any(
              Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
              Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
              Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
            )
          end

        class PredefinedMedia < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                Telnyx::Internal::AnyHash
              )
            end

          # Select from predefined media options.
          sig do
            returns(
              Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Type::OrSymbol
            )
          end
          attr_accessor :type

          # The predefined media to use. `silence` plays no background audio.
          sig do
            returns(
              Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value::OrSymbol
            )
          end
          attr_accessor :value

          # Volume level for the predefined background audio, from 0.0 to 1.0 in 0.1
          # increments. `0.0` plays silence.
          sig do
            returns(
              T.nilable(
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::OrFloat
              )
            )
          end
          attr_reader :volume

          sig do
            params(
              volume:
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::OrFloat
            ).void
          end
          attr_writer :volume

          sig do
            params(
              type:
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Type::OrSymbol,
              value:
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value::OrSymbol,
              volume:
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::OrFloat
            ).returns(T.attached_class)
          end
          def self.new(
            # Select from predefined media options.
            type:,
            # The predefined media to use. `silence` plays no background audio.
            value:,
            # Volume level for the predefined background audio, from 0.0 to 1.0 in 0.1
            # increments. `0.0` plays silence.
            volume: nil
          )
          end

          sig do
            override.returns(
              {
                type:
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Type::OrSymbol,
                value:
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value::OrSymbol,
                volume:
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::OrFloat
              }
            )
          end
          def to_hash
          end

          # Select from predefined media options.
          module Type
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PREDEFINED_MEDIA =
              T.let(
                :predefined_media,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The predefined media to use. `silence` plays no background audio.
          module Value
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            OFFICE =
              T.let(
                :office,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value::TaggedSymbol
              )
            SILENCE =
              T.let(
                :silence,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Value::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Volume level for the predefined background audio, from 0.0 to 1.0 in 0.1
          # increments. `0.0` plays silence.
          module Volume
            extend Telnyx::Internal::Type::Enum

            TaggedFloat =
              T.type_alias do
                T.all(
                  Float,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume
                )
              end
            OrFloat = T.type_alias { Float }

            VOLUME_0 =
              T.let(
                0,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_0_1 =
              T.let(
                0.1,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_0_2 =
              T.let(
                0.2,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_0_3 =
              T.let(
                0.3,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_0_4 =
              T.let(
                0.4,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_0_5 =
              T.let(
                0.5,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_0_6 =
              T.let(
                0.6,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_0_7 =
              T.let(
                0.7,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_0_8 =
              T.let(
                0.8,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_0_9 =
              T.let(
                0.9,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )
            VOLUME_1 =
              T.let(
                1,
                Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::Volume::TaggedFloat
                ]
              )
            end
            def self.values
            end
          end
        end

        class MediaURL < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                Telnyx::Internal::AnyHash
              )
            end

          # Provide a direct URL to an audio file. The audio loops during the relay session.
          sig do
            returns(
              Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::Type::OrSymbol
            )
          end
          attr_accessor :type

          # Absolute HTTP(S) URL of an MP3 or WAV file.
          sig { returns(String) }
          attr_accessor :value

          sig do
            params(
              type:
                Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::Type::OrSymbol,
              value: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Provide a direct URL to an audio file. The audio loops during the relay session.
            type:,
            # Absolute HTTP(S) URL of an MP3 or WAV file.
            value:
          )
          end

          sig do
            override.returns(
              {
                type:
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::Type::OrSymbol,
                value: String
              }
            )
          end
          def to_hash
          end

          # Provide a direct URL to an audio file. The audio loops during the relay session.
          module Type
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MEDIA_URL =
              T.let(
                :media_url,
                Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class MediaName < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName,
                Telnyx::Internal::AnyHash
              )
            end

          # Reference a previously uploaded media by its name from Telnyx Media Storage.
          sig do
            returns(
              Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::Type::OrSymbol
            )
          end
          attr_accessor :type

          # The `media_name` of a media asset created with the
          # [Media Storage API](/api-reference/media-storage-api/upload-media). The audio
          # loops during the relay session.
          sig { returns(String) }
          attr_accessor :value

          sig do
            params(
              type:
                Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::Type::OrSymbol,
              value: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Reference a previously uploaded media by its name from Telnyx Media Storage.
            type:,
            # The `media_name` of a media asset created with the
            # [Media Storage API](/api-reference/media-storage-api/upload-media). The audio
            # loops during the relay session.
            value:
          )
          end

          sig do
            override.returns(
              {
                type:
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::Type::OrSymbol,
                value: String
              }
            )
          end
          def to_hash
          end

          # Reference a previously uploaded media by its name from Telnyx Media Storage.
          module Type
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MEDIA_NAME =
              T.let(
                :media_name,
                Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        sig do
          override.returns(
            T::Array[Telnyx::Calls::ConversationRelayBackgroundAudio::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
