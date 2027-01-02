# typed: strong

module Telnyx
  module Models
    module AI
      # The handoff tool allows the assistant to hand off control of the conversation to
      # another AI assistant. By default, this will happen transparently to the end
      # user.
      module AssistantTool
        extend Telnyx::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Telnyx::AI::AssistantTool::Function,
              Telnyx::AI::InferenceEmbeddingWebhookToolParams,
              Telnyx::AI::AssistantTool::ClientSideTool,
              Telnyx::AI::RetrievalTool,
              Telnyx::AI::AssistantTool::Handoff,
              Telnyx::AI::AssistantTool::Hangup,
              Telnyx::AI::AssistantTool::Transfer,
              Telnyx::AI::AssistantTool::Invite,
              Telnyx::AI::AssistantTool::Refer,
              Telnyx::AI::AssistantTool::SendDtmf,
              Telnyx::AI::AssistantTool::SendMessage,
              Telnyx::AI::AssistantTool::SkipTurn,
              Telnyx::AI::AssistantTool::Vision,
              Telnyx::AI::AssistantTool::Pay,
              Telnyx::AI::AssistantTool::UpdateDynamicVariables
            )
          end

        class Function < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::Function,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::AI::OpenAI::FunctionDefinition) }
          attr_reader :function

          sig do
            params(
              function: Telnyx::AI::OpenAI::FunctionDefinition::OrHash
            ).void
          end
          attr_writer :function

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          sig do
            params(
              function: Telnyx::AI::OpenAI::FunctionDefinition::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            function:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :function
          )
          end

          sig do
            override.returns(
              {
                function: Telnyx::AI::OpenAI::FunctionDefinition,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end
        end

        class ClientSideTool < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::ClientSideTool,
                Telnyx::Internal::AnyHash
              )
            end

          sig do
            returns(Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool)
          end
          attr_reader :client_side_tool

          sig do
            params(
              client_side_tool:
                Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::OrHash
            ).void
          end
          attr_writer :client_side_tool

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          sig do
            params(
              client_side_tool:
                Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            client_side_tool:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :client_side_tool
          )
          end

          sig do
            override.returns(
              {
                client_side_tool:
                  Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end

          class ClientSideTool < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool,
                  Telnyx::Internal::AnyHash
                )
              end

            # The description of the tool.
            sig { returns(String) }
            attr_accessor :description

            # The name of the tool.
            sig { returns(String) }
            attr_accessor :name

            # The parameters the tool accepts, described as a JSON Schema object. See the
            # [JSON Schema reference](https://json-schema.org/understanding-json-schema) for
            # documentation about the format
            sig do
              returns(
                Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters
              )
            end
            attr_reader :parameters

            sig do
              params(
                parameters:
                  Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters::OrHash
              ).void
            end
            attr_writer :parameters

            sig do
              params(
                description: String,
                name: String,
                parameters:
                  Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # The description of the tool.
              description:,
              # The name of the tool.
              name:,
              # The parameters the tool accepts, described as a JSON Schema object. See the
              # [JSON Schema reference](https://json-schema.org/understanding-json-schema) for
              # documentation about the format
              parameters:
            )
            end

            sig do
              override.returns(
                {
                  description: String,
                  name: String,
                  parameters:
                    Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters
                }
              )
            end
            def to_hash
            end

            class Parameters < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters,
                    Telnyx::Internal::AnyHash
                  )
                end

              # The properties of the parameters.
              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_reader :properties

              sig { params(properties: T::Hash[Symbol, T.anything]).void }
              attr_writer :properties

              # The required properties of the parameters.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :required

              sig { params(required: T::Array[String]).void }
              attr_writer :required

              sig do
                returns(
                  T.nilable(
                    Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters::Type::OrSymbol
                  )
                )
              end
              attr_reader :type

              sig do
                params(
                  type:
                    Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters::Type::OrSymbol
                ).void
              end
              attr_writer :type

              # The parameters the tool accepts, described as a JSON Schema object. See the
              # [JSON Schema reference](https://json-schema.org/understanding-json-schema) for
              # documentation about the format
              sig do
                params(
                  properties: T::Hash[Symbol, T.anything],
                  required: T::Array[String],
                  type:
                    Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters::Type::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The properties of the parameters.
                properties: nil,
                # The required properties of the parameters.
                required: nil,
                type: nil
              )
              end

              sig do
                override.returns(
                  {
                    properties: T::Hash[Symbol, T.anything],
                    required: T::Array[String],
                    type:
                      Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters::Type::OrSymbol
                  }
                )
              end
              def to_hash
              end

              module Type
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                OBJECT =
                  T.let(
                    :object,
                    Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::AI::AssistantTool::ClientSideTool::ClientSideTool::Parameters::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end
        end

        class Handoff < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::Handoff,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::AI::AssistantTool::Handoff::Handoff) }
          attr_reader :handoff

          sig do
            params(
              handoff: Telnyx::AI::AssistantTool::Handoff::Handoff::OrHash
            ).void
          end
          attr_writer :handoff

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          # The handoff tool allows the assistant to hand off control of the conversation to
          # another AI assistant. By default, this will happen transparently to the end
          # user.
          sig do
            params(
              handoff: Telnyx::AI::AssistantTool::Handoff::Handoff::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            handoff:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :handoff
          )
          end

          sig do
            override.returns(
              {
                handoff: Telnyx::AI::AssistantTool::Handoff::Handoff,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end

          class Handoff < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::AssistantTool::Handoff::Handoff,
                  Telnyx::Internal::AnyHash
                )
              end

            # List of possible assistants that can receive a handoff.
            sig do
              returns(
                T::Array[
                  Telnyx::AI::AssistantTool::Handoff::Handoff::AIAssistant
                ]
              )
            end
            attr_accessor :ai_assistants

            # With the unified voice mode all assistants share the same voice, making the
            # handoff transparent to the user. With the distinct voice mode all assistants
            # retain their voice configuration, providing the experience of a conference call
            # with a team of assistants.
            sig do
              returns(
                T.nilable(
                  Telnyx::AI::AssistantTool::Handoff::Handoff::VoiceMode::OrSymbol
                )
              )
            end
            attr_reader :voice_mode

            sig do
              params(
                voice_mode:
                  Telnyx::AI::AssistantTool::Handoff::Handoff::VoiceMode::OrSymbol
              ).void
            end
            attr_writer :voice_mode

            sig do
              params(
                ai_assistants:
                  T::Array[
                    Telnyx::AI::AssistantTool::Handoff::Handoff::AIAssistant::OrHash
                  ],
                voice_mode:
                  Telnyx::AI::AssistantTool::Handoff::Handoff::VoiceMode::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # List of possible assistants that can receive a handoff.
              ai_assistants:,
              # With the unified voice mode all assistants share the same voice, making the
              # handoff transparent to the user. With the distinct voice mode all assistants
              # retain their voice configuration, providing the experience of a conference call
              # with a team of assistants.
              voice_mode: nil
            )
            end

            sig do
              override.returns(
                {
                  ai_assistants:
                    T::Array[
                      Telnyx::AI::AssistantTool::Handoff::Handoff::AIAssistant
                    ],
                  voice_mode:
                    Telnyx::AI::AssistantTool::Handoff::Handoff::VoiceMode::OrSymbol
                }
              )
            end
            def to_hash
            end

            class AIAssistant < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Handoff::Handoff::AIAssistant,
                    Telnyx::Internal::AnyHash
                  )
                end

              # The ID of the assistant to hand off to.
              sig { returns(String) }
              attr_accessor :id

              # Helpful name for giving context on when to handoff to the assistant.
              sig { returns(String) }
              attr_accessor :name

              sig { params(id: String, name: String).returns(T.attached_class) }
              def self.new(
                # The ID of the assistant to hand off to.
                id:,
                # Helpful name for giving context on when to handoff to the assistant.
                name:
              )
              end

              sig { override.returns({ id: String, name: String }) }
              def to_hash
              end
            end

            # With the unified voice mode all assistants share the same voice, making the
            # handoff transparent to the user. With the distinct voice mode all assistants
            # retain their voice configuration, providing the experience of a conference call
            # with a team of assistants.
            module VoiceMode
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::AI::AssistantTool::Handoff::Handoff::VoiceMode
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              UNIFIED =
                T.let(
                  :unified,
                  Telnyx::AI::AssistantTool::Handoff::Handoff::VoiceMode::TaggedSymbol
                )
              DISTINCT =
                T.let(
                  :distinct,
                  Telnyx::AI::AssistantTool::Handoff::Handoff::VoiceMode::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::AssistantTool::Handoff::Handoff::VoiceMode::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class Hangup < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::Hangup,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::AI::HangupToolParams) }
          attr_reader :hangup

          sig { params(hangup: Telnyx::AI::HangupToolParams::OrHash).void }
          attr_writer :hangup

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          sig do
            params(
              hangup: Telnyx::AI::HangupToolParams::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            hangup:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :hangup
          )
          end

          sig do
            override.returns(
              {
                hangup: Telnyx::AI::HangupToolParams,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end
        end

        class Transfer < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::Transfer,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::AI::AssistantTool::Transfer::Transfer) }
          attr_reader :transfer

          sig do
            params(
              transfer: Telnyx::AI::AssistantTool::Transfer::Transfer::OrHash
            ).void
          end
          attr_writer :transfer

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          sig do
            params(
              transfer: Telnyx::AI::AssistantTool::Transfer::Transfer::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            transfer:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :transfer
          )
          end

          sig do
            override.returns(
              {
                transfer: Telnyx::AI::AssistantTool::Transfer::Transfer,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end

          class Transfer < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::AssistantTool::Transfer::Transfer,
                  Telnyx::Internal::AnyHash
                )
              end

            # Number or SIP URI placing the call.
            sig { returns(String) }
            attr_accessor :from

            # The different possible targets of the transfer. The assistant will be able to
            # choose one of the targets to transfer the call to. This can also be a dynamic
            # variable string like `{{ targets }}` where `targets` is returned by the dynamic
            # variables webhook and resolves to an array of target objects at runtime.
            sig do
              returns(
                Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::Variants
              )
            end
            attr_accessor :targets

            # Plays a short beep once the transfer completes and the calls are bridged, so the
            # transfer destination knows the caller is now on the line. The warm transfer
            # message plays before the bridge; this marks the moment the caller actually
            # joins. Works with and without `warm_transfer_acceptance`.
            sig do
              returns(
                T.nilable(
                  Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep
                )
              )
            end
            attr_reader :bridge_beep

            sig do
              params(
                bridge_beep:
                  Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::OrHash
              ).void
            end
            attr_writer :bridge_beep

            # Custom headers to be added to the SIP INVITE for the transfer command.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Telnyx::AI::AssistantTool::Transfer::Transfer::CustomHeader
                  ]
                )
              )
            end
            attr_reader :custom_headers

            sig do
              params(
                custom_headers:
                  T::Array[
                    Telnyx::AI::AssistantTool::Transfer::Transfer::CustomHeader::OrHash
                  ]
              ).void
            end
            attr_writer :custom_headers

            # A description of the transfer tool. By default, Telnyx generates this
            # automatically based on the configured targets. Typically only set when importing
            # an assistant from another provider that allowed a custom description; in that
            # case the provided value is preserved. Most users should leave this empty and let
            # Telnyx manage it.
            sig { returns(T.nilable(String)) }
            attr_reader :description

            sig { params(description: String).void }
            attr_writer :description

            # How long, in seconds, the dialled destination may keep ringing before the
            # transfer leg is hung up. Mirrors the Call Control dial command's `timeout_secs`
            # (minimum 5, maximum 600); when omitted, the transfer default of 30 seconds
            # applies. The warm-transfer acceptance `timeout_secs` is the separate post-answer
            # consult timer.
            sig { returns(T.nilable(Integer)) }
            attr_reader :dial_timeout_secs

            sig { params(dial_timeout_secs: Integer).void }
            attr_writer :dial_timeout_secs

            # The number the inbound call was received on, forwarded so an unverified
            # non-Telnyx `from` can be used as the caller id -- typically to transfer out as
            # the original caller by pairing `from: "{{telnyx_end_user_target}}"` with
            # `diversion: "{{telnyx_agent_target}}"`. The caller id is only accepted while
            # that number is still on an active inbound call to this `diversion` number, and
            # the `diversion` number must be one you own or have verified.
            sig { returns(T.nilable(String)) }
            attr_reader :diversion

            sig { params(diversion: String).void }
            attr_writer :diversion

            # SIP edge region the transfer leg egresses from (the Call Control dial command's
            # `sip_region`). When omitted, the default `US` region is used; the platform
            # validates the value.
            sig do
              returns(T.nilable(Telnyx::AI::Assistants::SipRegion::OrSymbol))
            end
            attr_reader :sip_region

            sig do
              params(
                sip_region: Telnyx::AI::Assistants::SipRegion::OrSymbol
              ).void
            end
            attr_writer :sip_region

            # Configuration for voicemail detection (AMD - Answering Machine Detection) on the
            # transferred call. Allows the assistant to detect when a voicemail system answers
            # the transferred call and take appropriate action.
            sig do
              returns(
                T.nilable(
                  Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection
                )
              )
            end
            attr_reader :voicemail_detection

            sig do
              params(
                voicemail_detection:
                  Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OrHash
              ).void
            end
            attr_writer :voicemail_detection

            # Optional delay in milliseconds before playing the warm message audio when the
            # transferred call is answered. When set, the audio_url is not included in the
            # dial command; instead, playback starts after the specified delay. When not set,
            # existing behavior (audio_url in dial) is preserved.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :warm_message_delay_ms

            # Requires the transfer destination to accept the call before the caller is
            # bridged. When enabled, the assistant speaks privately with the destination after
            # they answer — delivering the warm transfer message and asking whether they take
            # the call — while the caller keeps hearing ringback. The assistant then finalizes
            # the transfer with the built-in `complete_transfer` tool: an accept bridges the
            # calls, a decline hangs up the destination and returns the assistant to the
            # caller with the reason the destination gave. Requires either
            # `warm_transfer_instructions` or a `message` on every target, otherwise the
            # assistant fails to save. Only available for calls started with
            # `ai_assistant_start`; single-caller conversations only (a conference or
            # additional invited participants fall back to a regular warm transfer).
            sig do
              returns(
                T.nilable(
                  Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance
                )
              )
            end
            attr_reader :warm_transfer_acceptance

            sig do
              params(
                warm_transfer_acceptance:
                  Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::OrHash
              ).void
            end
            attr_writer :warm_transfer_acceptance

            # Natural language instructions for your agent for how to provide context for the
            # transfer recipient.
            sig { returns(T.nilable(String)) }
            attr_reader :warm_transfer_instructions

            sig { params(warm_transfer_instructions: String).void }
            attr_writer :warm_transfer_instructions

            sig do
              params(
                from: String,
                targets:
                  Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::Variants,
                bridge_beep:
                  Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::OrHash,
                custom_headers:
                  T::Array[
                    Telnyx::AI::AssistantTool::Transfer::Transfer::CustomHeader::OrHash
                  ],
                description: String,
                dial_timeout_secs: Integer,
                diversion: String,
                sip_region: Telnyx::AI::Assistants::SipRegion::OrSymbol,
                voicemail_detection:
                  Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OrHash,
                warm_message_delay_ms: T.nilable(Integer),
                warm_transfer_acceptance:
                  Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::OrHash,
                warm_transfer_instructions: String
              ).returns(T.attached_class)
            end
            def self.new(
              # Number or SIP URI placing the call.
              from:,
              # The different possible targets of the transfer. The assistant will be able to
              # choose one of the targets to transfer the call to. This can also be a dynamic
              # variable string like `{{ targets }}` where `targets` is returned by the dynamic
              # variables webhook and resolves to an array of target objects at runtime.
              targets:,
              # Plays a short beep once the transfer completes and the calls are bridged, so the
              # transfer destination knows the caller is now on the line. The warm transfer
              # message plays before the bridge; this marks the moment the caller actually
              # joins. Works with and without `warm_transfer_acceptance`.
              bridge_beep: nil,
              # Custom headers to be added to the SIP INVITE for the transfer command.
              custom_headers: nil,
              # A description of the transfer tool. By default, Telnyx generates this
              # automatically based on the configured targets. Typically only set when importing
              # an assistant from another provider that allowed a custom description; in that
              # case the provided value is preserved. Most users should leave this empty and let
              # Telnyx manage it.
              description: nil,
              # How long, in seconds, the dialled destination may keep ringing before the
              # transfer leg is hung up. Mirrors the Call Control dial command's `timeout_secs`
              # (minimum 5, maximum 600); when omitted, the transfer default of 30 seconds
              # applies. The warm-transfer acceptance `timeout_secs` is the separate post-answer
              # consult timer.
              dial_timeout_secs: nil,
              # The number the inbound call was received on, forwarded so an unverified
              # non-Telnyx `from` can be used as the caller id -- typically to transfer out as
              # the original caller by pairing `from: "{{telnyx_end_user_target}}"` with
              # `diversion: "{{telnyx_agent_target}}"`. The caller id is only accepted while
              # that number is still on an active inbound call to this `diversion` number, and
              # the `diversion` number must be one you own or have verified.
              diversion: nil,
              # SIP edge region the transfer leg egresses from (the Call Control dial command's
              # `sip_region`). When omitted, the default `US` region is used; the platform
              # validates the value.
              sip_region: nil,
              # Configuration for voicemail detection (AMD - Answering Machine Detection) on the
              # transferred call. Allows the assistant to detect when a voicemail system answers
              # the transferred call and take appropriate action.
              voicemail_detection: nil,
              # Optional delay in milliseconds before playing the warm message audio when the
              # transferred call is answered. When set, the audio_url is not included in the
              # dial command; instead, playback starts after the specified delay. When not set,
              # existing behavior (audio_url in dial) is preserved.
              warm_message_delay_ms: nil,
              # Requires the transfer destination to accept the call before the caller is
              # bridged. When enabled, the assistant speaks privately with the destination after
              # they answer — delivering the warm transfer message and asking whether they take
              # the call — while the caller keeps hearing ringback. The assistant then finalizes
              # the transfer with the built-in `complete_transfer` tool: an accept bridges the
              # calls, a decline hangs up the destination and returns the assistant to the
              # caller with the reason the destination gave. Requires either
              # `warm_transfer_instructions` or a `message` on every target, otherwise the
              # assistant fails to save. Only available for calls started with
              # `ai_assistant_start`; single-caller conversations only (a conference or
              # additional invited participants fall back to a regular warm transfer).
              warm_transfer_acceptance: nil,
              # Natural language instructions for your agent for how to provide context for the
              # transfer recipient.
              warm_transfer_instructions: nil
            )
            end

            sig do
              override.returns(
                {
                  from: String,
                  targets:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::Variants,
                  bridge_beep:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep,
                  custom_headers:
                    T::Array[
                      Telnyx::AI::AssistantTool::Transfer::Transfer::CustomHeader
                    ],
                  description: String,
                  dial_timeout_secs: Integer,
                  diversion: String,
                  sip_region: Telnyx::AI::Assistants::SipRegion::OrSymbol,
                  voicemail_detection:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection,
                  warm_message_delay_ms: T.nilable(Integer),
                  warm_transfer_acceptance:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance,
                  warm_transfer_instructions: String
                }
              )
            end
            def to_hash
            end

            # The different possible targets of the transfer. The assistant will be able to
            # choose one of the targets to transfer the call to. This can also be a dynamic
            # variable string like `{{ targets }}` where `targets` is returned by the dynamic
            # variables webhook and resolves to an array of target objects at runtime.
            module Targets
              extend Telnyx::Internal::Type::Union

              Variants =
                T.type_alias do
                  T.any(
                    T::Array[
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList
                    ],
                    String
                  )
                end

              class TargetsList < Telnyx::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList,
                      Telnyx::Internal::AnyHash
                    )
                  end

                # The destination number or SIP URI of the call.
                sig { returns(String) }
                attr_accessor :to

                # DTMF digits to send automatically after the transfer destination answers. Useful
                # for reaching an extension behind an IVR (e.g. `"200"` to dial extension 200 once
                # the called party picks up). Allowed characters: `0-9`, `A-D`, `w` (0.5s pause),
                # `W` (1s pause), `*`, `#`. Maximum 64 characters. When omitted, no automatic DTMF
                # is sent.
                sig { returns(T.nilable(String)) }
                attr_reader :extension

                sig { params(extension: String).void }
                attr_writer :extension

                # Media encryption for the transfer leg: `SRTP` (SDES-SRTP) or `DTLS` (DTLS-SRTP).
                # Applies when `to` is a SIP URI; ignored for phone numbers.
                sig do
                  returns(
                    T.nilable(
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::MediaEncryption::OrSymbol
                    )
                  )
                end
                attr_reader :media_encryption

                sig do
                  params(
                    media_encryption:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::MediaEncryption::OrSymbol
                  ).void
                end
                attr_writer :media_encryption

                # The warm transfer message to deliver to this specific target. When set, it takes
                # precedence over the message the assistant composes from
                # `warm_transfer_instructions`.
                sig { returns(T.nilable(String)) }
                attr_reader :message

                sig { params(message: String).void }
                attr_writer :message

                # The name of the target.
                sig { returns(T.nilable(String)) }
                attr_reader :name

                sig { params(name: String).void }
                attr_writer :name

                # SIP Authentication password used for SIP challenges. Applies when `to` is a SIP
                # URI.
                sig { returns(T.nilable(String)) }
                attr_reader :sip_auth_password

                sig { params(sip_auth_password: String).void }
                attr_writer :sip_auth_password

                # SIP Authentication username used for SIP challenges. Applies when `to` is a SIP
                # URI.
                sig { returns(T.nilable(String)) }
                attr_reader :sip_auth_username

                sig { params(sip_auth_username: String).void }
                attr_writer :sip_auth_username

                # SIP signaling transport for the transfer leg. Use `TLS` for endpoints that only
                # accept TLS (typically on port 5061), such as Cisco Webex. Applies when `to` is a
                # SIP URI; ignored for phone numbers.
                sig do
                  returns(
                    T.nilable(
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::SipTransportProtocol::OrSymbol
                    )
                  )
                end
                attr_reader :sip_transport_protocol

                sig do
                  params(
                    sip_transport_protocol:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::SipTransportProtocol::OrSymbol
                  ).void
                end
                attr_writer :sip_transport_protocol

                sig do
                  params(
                    to: String,
                    extension: String,
                    media_encryption:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::MediaEncryption::OrSymbol,
                    message: String,
                    name: String,
                    sip_auth_password: String,
                    sip_auth_username: String,
                    sip_transport_protocol:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::SipTransportProtocol::OrSymbol
                  ).returns(T.attached_class)
                end
                def self.new(
                  # The destination number or SIP URI of the call.
                  to:,
                  # DTMF digits to send automatically after the transfer destination answers. Useful
                  # for reaching an extension behind an IVR (e.g. `"200"` to dial extension 200 once
                  # the called party picks up). Allowed characters: `0-9`, `A-D`, `w` (0.5s pause),
                  # `W` (1s pause), `*`, `#`. Maximum 64 characters. When omitted, no automatic DTMF
                  # is sent.
                  extension: nil,
                  # Media encryption for the transfer leg: `SRTP` (SDES-SRTP) or `DTLS` (DTLS-SRTP).
                  # Applies when `to` is a SIP URI; ignored for phone numbers.
                  media_encryption: nil,
                  # The warm transfer message to deliver to this specific target. When set, it takes
                  # precedence over the message the assistant composes from
                  # `warm_transfer_instructions`.
                  message: nil,
                  # The name of the target.
                  name: nil,
                  # SIP Authentication password used for SIP challenges. Applies when `to` is a SIP
                  # URI.
                  sip_auth_password: nil,
                  # SIP Authentication username used for SIP challenges. Applies when `to` is a SIP
                  # URI.
                  sip_auth_username: nil,
                  # SIP signaling transport for the transfer leg. Use `TLS` for endpoints that only
                  # accept TLS (typically on port 5061), such as Cisco Webex. Applies when `to` is a
                  # SIP URI; ignored for phone numbers.
                  sip_transport_protocol: nil
                )
                end

                sig do
                  override.returns(
                    {
                      to: String,
                      extension: String,
                      media_encryption:
                        Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::MediaEncryption::OrSymbol,
                      message: String,
                      name: String,
                      sip_auth_password: String,
                      sip_auth_username: String,
                      sip_transport_protocol:
                        Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::SipTransportProtocol::OrSymbol
                    }
                  )
                end
                def to_hash
                end

                # Media encryption for the transfer leg: `SRTP` (SDES-SRTP) or `DTLS` (DTLS-SRTP).
                # Applies when `to` is a SIP URI; ignored for phone numbers.
                module MediaEncryption
                  extend Telnyx::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::MediaEncryption
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DISABLED =
                    T.let(
                      :disabled,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::MediaEncryption::TaggedSymbol
                    )
                  SRTP =
                    T.let(
                      :SRTP,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::MediaEncryption::TaggedSymbol
                    )
                  DTLS =
                    T.let(
                      :DTLS,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::MediaEncryption::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::MediaEncryption::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end

                # SIP signaling transport for the transfer leg. Use `TLS` for endpoints that only
                # accept TLS (typically on port 5061), such as Cisco Webex. Applies when `to` is a
                # SIP URI; ignored for phone numbers.
                module SipTransportProtocol
                  extend Telnyx::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::SipTransportProtocol
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  UDP =
                    T.let(
                      :UDP,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::SipTransportProtocol::TaggedSymbol
                    )
                  TCP =
                    T.let(
                      :TCP,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::SipTransportProtocol::TaggedSymbol
                    )
                  TLS =
                    T.let(
                      :TLS,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::SipTransportProtocol::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList::SipTransportProtocol::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::Variants
                  ]
                )
              end
              def self.variants
              end

              TargetsListArray =
                T.let(
                  Telnyx::Internal::Type::ArrayOf[
                    Telnyx::AI::AssistantTool::Transfer::Transfer::Targets::TargetsList
                  ],
                  Telnyx::Internal::Type::Converter
                )
            end

            class BridgeBeep < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep,
                    Telnyx::Internal::AnyHash
                  )
                end

              # Whether to play the beep when the calls are bridged.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :enabled

              sig { params(enabled: T::Boolean).void }
              attr_writer :enabled

              # Who hears the beep. `self` plays it to the transfer destination only; `both`
              # plays it to the destination and the original caller.
              sig do
                returns(
                  T.nilable(
                    Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::TargetLegs::OrSymbol
                  )
                )
              end
              attr_reader :target_legs

              sig do
                params(
                  target_legs:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::TargetLegs::OrSymbol
                ).void
              end
              attr_writer :target_legs

              # Plays a short beep once the transfer completes and the calls are bridged, so the
              # transfer destination knows the caller is now on the line. The warm transfer
              # message plays before the bridge; this marks the moment the caller actually
              # joins. Works with and without `warm_transfer_acceptance`.
              sig do
                params(
                  enabled: T::Boolean,
                  target_legs:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::TargetLegs::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Whether to play the beep when the calls are bridged.
                enabled: nil,
                # Who hears the beep. `self` plays it to the transfer destination only; `both`
                # plays it to the destination and the original caller.
                target_legs: nil
              )
              end

              sig do
                override.returns(
                  {
                    enabled: T::Boolean,
                    target_legs:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::TargetLegs::OrSymbol
                  }
                )
              end
              def to_hash
              end

              # Who hears the beep. `self` plays it to the transfer destination only; `both`
              # plays it to the destination and the original caller.
              module TargetLegs
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::TargetLegs
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                SELF =
                  T.let(
                    :self,
                    Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::TargetLegs::TaggedSymbol
                  )
                BOTH =
                  T.let(
                    :both,
                    Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::TargetLegs::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::AI::AssistantTool::Transfer::Transfer::BridgeBeep::TargetLegs::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class CustomHeader < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Transfer::Transfer::CustomHeader,
                    Telnyx::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              # The value of the header. Note that we support mustache templating for the value.
              # For example you can use
              # `{{#integration_secret}}test-secret{{/integration_secret}}` to pass the value of
              # the integration secret.
              sig { returns(T.nilable(String)) }
              attr_reader :value

              sig { params(value: String).void }
              attr_writer :value

              sig do
                params(name: String, value: String).returns(T.attached_class)
              end
              def self.new(
                name: nil,
                # The value of the header. Note that we support mustache templating for the value.
                # For example you can use
                # `{{#integration_secret}}test-secret{{/integration_secret}}` to pass the value of
                # the integration secret.
                value: nil
              )
              end

              sig { override.returns({ name: String, value: String }) }
              def to_hash
              end
            end

            class VoicemailDetection < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection,
                    Telnyx::Internal::AnyHash
                  )
                end

              # Advanced AMD detection configuration parameters. All values are optional -
              # Telnyx will use defaults if not specified.
              sig do
                returns(
                  T.nilable(
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionConfig
                  )
                )
              end
              attr_reader :detection_config

              sig do
                params(
                  detection_config:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionConfig::OrHash
                ).void
              end
              attr_writer :detection_config

              # The AMD detection mode to use. 'premium' enables premium answering machine
              # detection. 'disabled' turns off AMD detection.
              sig do
                returns(
                  T.nilable(
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionMode::OrSymbol
                  )
                )
              end
              attr_reader :detection_mode

              sig do
                params(
                  detection_mode:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionMode::OrSymbol
                ).void
              end
              attr_writer :detection_mode

              # Action to take when voicemail is detected on the transferred call.
              sig do
                returns(
                  T.nilable(
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected
                  )
                )
              end
              attr_reader :on_voicemail_detected

              sig do
                params(
                  on_voicemail_detected:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::OrHash
                ).void
              end
              attr_writer :on_voicemail_detected

              # Configuration for voicemail detection (AMD - Answering Machine Detection) on the
              # transferred call. Allows the assistant to detect when a voicemail system answers
              # the transferred call and take appropriate action.
              sig do
                params(
                  detection_config:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionConfig::OrHash,
                  detection_mode:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionMode::OrSymbol,
                  on_voicemail_detected:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                # Advanced AMD detection configuration parameters. All values are optional -
                # Telnyx will use defaults if not specified.
                detection_config: nil,
                # The AMD detection mode to use. 'premium' enables premium answering machine
                # detection. 'disabled' turns off AMD detection.
                detection_mode: nil,
                # Action to take when voicemail is detected on the transferred call.
                on_voicemail_detected: nil
              )
              end

              sig do
                override.returns(
                  {
                    detection_config:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionConfig,
                    detection_mode:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionMode::OrSymbol,
                    on_voicemail_detected:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected
                  }
                )
              end
              def to_hash
              end

              class DetectionConfig < Telnyx::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionConfig,
                      Telnyx::Internal::AnyHash
                    )
                  end

                # Duration of silence after greeting detection before finalizing the result.
                sig { returns(T.nilable(Integer)) }
                attr_reader :after_greeting_silence_millis

                sig { params(after_greeting_silence_millis: Integer).void }
                attr_writer :after_greeting_silence_millis

                # Maximum silence duration between words during greeting.
                sig { returns(T.nilable(Integer)) }
                attr_reader :between_words_silence_millis

                sig { params(between_words_silence_millis: Integer).void }
                attr_writer :between_words_silence_millis

                # Expected duration of greeting speech.
                sig { returns(T.nilable(Integer)) }
                attr_reader :greeting_duration_millis

                sig { params(greeting_duration_millis: Integer).void }
                attr_writer :greeting_duration_millis

                # Duration of silence after the greeting to wait before considering the greeting
                # complete.
                sig { returns(T.nilable(Integer)) }
                attr_reader :greeting_silence_duration_millis

                sig { params(greeting_silence_duration_millis: Integer).void }
                attr_writer :greeting_silence_duration_millis

                # Maximum time to spend analyzing the greeting.
                sig { returns(T.nilable(Integer)) }
                attr_reader :greeting_total_analysis_time_millis

                sig do
                  params(greeting_total_analysis_time_millis: Integer).void
                end
                attr_writer :greeting_total_analysis_time_millis

                # Maximum silence duration at the start of the call before speech.
                sig { returns(T.nilable(Integer)) }
                attr_reader :initial_silence_millis

                sig { params(initial_silence_millis: Integer).void }
                attr_writer :initial_silence_millis

                # Maximum number of words expected in a human greeting.
                sig { returns(T.nilable(Integer)) }
                attr_reader :maximum_number_of_words

                sig { params(maximum_number_of_words: Integer).void }
                attr_writer :maximum_number_of_words

                # Maximum duration of a single word.
                sig { returns(T.nilable(Integer)) }
                attr_reader :maximum_word_length_millis

                sig { params(maximum_word_length_millis: Integer).void }
                attr_writer :maximum_word_length_millis

                # Minimum duration for audio to be considered a word.
                sig { returns(T.nilable(Integer)) }
                attr_reader :min_word_length_millis

                sig { params(min_word_length_millis: Integer).void }
                attr_writer :min_word_length_millis

                # Audio level threshold for silence detection.
                sig { returns(T.nilable(Integer)) }
                attr_reader :silence_threshold

                sig { params(silence_threshold: Integer).void }
                attr_writer :silence_threshold

                # Total time allowed for AMD analysis.
                sig { returns(T.nilable(Integer)) }
                attr_reader :total_analysis_time_millis

                sig { params(total_analysis_time_millis: Integer).void }
                attr_writer :total_analysis_time_millis

                # Advanced AMD detection configuration parameters. All values are optional -
                # Telnyx will use defaults if not specified.
                sig do
                  params(
                    after_greeting_silence_millis: Integer,
                    between_words_silence_millis: Integer,
                    greeting_duration_millis: Integer,
                    greeting_silence_duration_millis: Integer,
                    greeting_total_analysis_time_millis: Integer,
                    initial_silence_millis: Integer,
                    maximum_number_of_words: Integer,
                    maximum_word_length_millis: Integer,
                    min_word_length_millis: Integer,
                    silence_threshold: Integer,
                    total_analysis_time_millis: Integer
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Duration of silence after greeting detection before finalizing the result.
                  after_greeting_silence_millis: nil,
                  # Maximum silence duration between words during greeting.
                  between_words_silence_millis: nil,
                  # Expected duration of greeting speech.
                  greeting_duration_millis: nil,
                  # Duration of silence after the greeting to wait before considering the greeting
                  # complete.
                  greeting_silence_duration_millis: nil,
                  # Maximum time to spend analyzing the greeting.
                  greeting_total_analysis_time_millis: nil,
                  # Maximum silence duration at the start of the call before speech.
                  initial_silence_millis: nil,
                  # Maximum number of words expected in a human greeting.
                  maximum_number_of_words: nil,
                  # Maximum duration of a single word.
                  maximum_word_length_millis: nil,
                  # Minimum duration for audio to be considered a word.
                  min_word_length_millis: nil,
                  # Audio level threshold for silence detection.
                  silence_threshold: nil,
                  # Total time allowed for AMD analysis.
                  total_analysis_time_millis: nil
                )
                end

                sig do
                  override.returns(
                    {
                      after_greeting_silence_millis: Integer,
                      between_words_silence_millis: Integer,
                      greeting_duration_millis: Integer,
                      greeting_silence_duration_millis: Integer,
                      greeting_total_analysis_time_millis: Integer,
                      initial_silence_millis: Integer,
                      maximum_number_of_words: Integer,
                      maximum_word_length_millis: Integer,
                      min_word_length_millis: Integer,
                      silence_threshold: Integer,
                      total_analysis_time_millis: Integer
                    }
                  )
                end
                def to_hash
                end
              end

              # The AMD detection mode to use. 'premium' enables premium answering machine
              # detection. 'disabled' turns off AMD detection.
              module DetectionMode
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DISABLED =
                  T.let(
                    :disabled,
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionMode::TaggedSymbol
                  )
                PREMIUM =
                  T.let(
                    :premium,
                    Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::DetectionMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class OnVoicemailDetected < Telnyx::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected,
                      Telnyx::Internal::AnyHash
                    )
                  end

                # The action to take when voicemail is detected. 'stop_transfer' hangs up
                # immediately. 'leave_message_and_stop_transfer' leaves a message then hangs up.
                sig do
                  returns(
                    T.nilable(
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::Action::OrSymbol
                    )
                  )
                end
                attr_reader :action

                sig do
                  params(
                    action:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::Action::OrSymbol
                  ).void
                end
                attr_writer :action

                # Configuration for the voicemail message to leave. Only applicable when action is
                # 'leave_message_and_stop_transfer'.
                sig do
                  returns(
                    T.nilable(
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage
                    )
                  )
                end
                attr_reader :voicemail_message

                sig do
                  params(
                    voicemail_message:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::OrHash
                  ).void
                end
                attr_writer :voicemail_message

                # Action to take when voicemail is detected on the transferred call.
                sig do
                  params(
                    action:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::Action::OrSymbol,
                    voicemail_message:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::OrHash
                  ).returns(T.attached_class)
                end
                def self.new(
                  # The action to take when voicemail is detected. 'stop_transfer' hangs up
                  # immediately. 'leave_message_and_stop_transfer' leaves a message then hangs up.
                  action: nil,
                  # Configuration for the voicemail message to leave. Only applicable when action is
                  # 'leave_message_and_stop_transfer'.
                  voicemail_message: nil
                )
                end

                sig do
                  override.returns(
                    {
                      action:
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::Action::OrSymbol,
                      voicemail_message:
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage
                    }
                  )
                end
                def to_hash
                end

                # The action to take when voicemail is detected. 'stop_transfer' hangs up
                # immediately. 'leave_message_and_stop_transfer' leaves a message then hangs up.
                module Action
                  extend Telnyx::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::Action
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  STOP_TRANSFER =
                    T.let(
                      :stop_transfer,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::Action::TaggedSymbol
                    )
                  LEAVE_MESSAGE_AND_STOP_TRANSFER =
                    T.let(
                      :leave_message_and_stop_transfer,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::Action::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::Action::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end

                class VoicemailMessage < Telnyx::Internal::Type::BaseModel
                  OrHash =
                    T.type_alias do
                      T.any(
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage,
                        Telnyx::Internal::AnyHash
                      )
                    end

                  # The specific message to leave as voicemail (converted to speech). Only
                  # applicable when type is 'message'.
                  sig { returns(T.nilable(String)) }
                  attr_reader :message

                  sig { params(message: String).void }
                  attr_writer :message

                  # The type of voicemail message. Use 'message' to leave a specific TTS message, or
                  # 'warm_transfer_instructions' to play the warm transfer audio.
                  sig do
                    returns(
                      T.nilable(
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type::OrSymbol
                      )
                    )
                  end
                  attr_reader :type

                  sig do
                    params(
                      type:
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type::OrSymbol
                    ).void
                  end
                  attr_writer :type

                  # Configuration for the voicemail message to leave. Only applicable when action is
                  # 'leave_message_and_stop_transfer'.
                  sig do
                    params(
                      message: String,
                      type:
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type::OrSymbol
                    ).returns(T.attached_class)
                  end
                  def self.new(
                    # The specific message to leave as voicemail (converted to speech). Only
                    # applicable when type is 'message'.
                    message: nil,
                    # The type of voicemail message. Use 'message' to leave a specific TTS message, or
                    # 'warm_transfer_instructions' to play the warm transfer audio.
                    type: nil
                  )
                  end

                  sig do
                    override.returns(
                      {
                        message: String,
                        type:
                          Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type::OrSymbol
                      }
                    )
                  end
                  def to_hash
                  end

                  # The type of voicemail message. Use 'message' to leave a specific TTS message, or
                  # 'warm_transfer_instructions' to play the warm transfer audio.
                  module Type
                    extend Telnyx::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    MESSAGE =
                      T.let(
                        :message,
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type::TaggedSymbol
                      )
                    WARM_TRANSFER_INSTRUCTIONS =
                      T.let(
                        :warm_transfer_instructions,
                        Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          Telnyx::AI::AssistantTool::Transfer::Transfer::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end
                end
              end
            end

            class WarmTransferAcceptance < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance,
                    Telnyx::Internal::AnyHash
                  )
                end

              # Whether the destination must accept the transfer before the calls are bridged.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :enabled

              sig { params(enabled: T::Boolean).void }
              attr_writer :enabled

              # Controls whether the private exchange between the assistant and the transfer
              # destination is kept out of the conversation. With `private` (default) the
              # exchange never reaches the conversation history, AI conversations, webhooks or
              # insights, and the transfer tool result is rewritten with the outcome only. With
              # `shared` the exchange stays in the conversation like any other messages.
              sig do
                returns(
                  T.nilable(
                    Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::EndUserTargetContextMode::OrSymbol
                  )
                )
              end
              attr_reader :end_user_target_context_mode

              sig do
                params(
                  end_user_target_context_mode:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::EndUserTargetContextMode::OrSymbol
                ).void
              end
              attr_writer :end_user_target_context_mode

              # Fail closed when the acceptance consult cannot run. Off by default: if the
              # consult cannot be set up for any reason — including where acceptance is
              # unavailable at all (`gather_using_ai`, Conversation Relay or web calls, a
              # conference, or additional invited participants) — the transfer degrades to a
              # plain warm transfer (the warm transfer message is played to the destination as
              # audio and the calls are bridged anyway). Set to true to treat those paths as a
              # decline instead: the destination is disconnected without being asked, the
              # assistant returns to the caller, and no bridge happens without an acceptance.
              # Only consult-setup failures are affected; the destination must still explicitly
              # accept on every consult that does run.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :require_acceptance

              sig { params(require_acceptance: T::Boolean).void }
              attr_writer :require_acceptance

              # How long, in seconds, the destination has to accept the transfer, counted from
              # when the private consult starts (right after the destination answers, or after
              # `warm_message_delay_ms`). The caller keeps hearing ringback the whole time. If
              # no acceptance arrives in time, the destination is hung up and the assistant
              # returns to the caller (the transfer fails as a timeout). Raise it for
              # destinations that answer before a human is on the line, such as a call-center
              # queue/ACD or an IVR playing hold audio; keep it as short as practical, since the
              # caller waits on ringback until it expires.
              sig { returns(T.nilable(Integer)) }
              attr_reader :timeout_secs

              sig { params(timeout_secs: Integer).void }
              attr_writer :timeout_secs

              # Requires the transfer destination to accept the call before the caller is
              # bridged. When enabled, the assistant speaks privately with the destination after
              # they answer — delivering the warm transfer message and asking whether they take
              # the call — while the caller keeps hearing ringback. The assistant then finalizes
              # the transfer with the built-in `complete_transfer` tool: an accept bridges the
              # calls, a decline hangs up the destination and returns the assistant to the
              # caller with the reason the destination gave. Requires either
              # `warm_transfer_instructions` or a `message` on every target, otherwise the
              # assistant fails to save. Only available for calls started with
              # `ai_assistant_start`; single-caller conversations only (a conference or
              # additional invited participants fall back to a regular warm transfer).
              sig do
                params(
                  enabled: T::Boolean,
                  end_user_target_context_mode:
                    Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::EndUserTargetContextMode::OrSymbol,
                  require_acceptance: T::Boolean,
                  timeout_secs: Integer
                ).returns(T.attached_class)
              end
              def self.new(
                # Whether the destination must accept the transfer before the calls are bridged.
                enabled: nil,
                # Controls whether the private exchange between the assistant and the transfer
                # destination is kept out of the conversation. With `private` (default) the
                # exchange never reaches the conversation history, AI conversations, webhooks or
                # insights, and the transfer tool result is rewritten with the outcome only. With
                # `shared` the exchange stays in the conversation like any other messages.
                end_user_target_context_mode: nil,
                # Fail closed when the acceptance consult cannot run. Off by default: if the
                # consult cannot be set up for any reason — including where acceptance is
                # unavailable at all (`gather_using_ai`, Conversation Relay or web calls, a
                # conference, or additional invited participants) — the transfer degrades to a
                # plain warm transfer (the warm transfer message is played to the destination as
                # audio and the calls are bridged anyway). Set to true to treat those paths as a
                # decline instead: the destination is disconnected without being asked, the
                # assistant returns to the caller, and no bridge happens without an acceptance.
                # Only consult-setup failures are affected; the destination must still explicitly
                # accept on every consult that does run.
                require_acceptance: nil,
                # How long, in seconds, the destination has to accept the transfer, counted from
                # when the private consult starts (right after the destination answers, or after
                # `warm_message_delay_ms`). The caller keeps hearing ringback the whole time. If
                # no acceptance arrives in time, the destination is hung up and the assistant
                # returns to the caller (the transfer fails as a timeout). Raise it for
                # destinations that answer before a human is on the line, such as a call-center
                # queue/ACD or an IVR playing hold audio; keep it as short as practical, since the
                # caller waits on ringback until it expires.
                timeout_secs: nil
              )
              end

              sig do
                override.returns(
                  {
                    enabled: T::Boolean,
                    end_user_target_context_mode:
                      Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::EndUserTargetContextMode::OrSymbol,
                    require_acceptance: T::Boolean,
                    timeout_secs: Integer
                  }
                )
              end
              def to_hash
              end

              # Controls whether the private exchange between the assistant and the transfer
              # destination is kept out of the conversation. With `private` (default) the
              # exchange never reaches the conversation history, AI conversations, webhooks or
              # insights, and the transfer tool result is rewritten with the outcome only. With
              # `shared` the exchange stays in the conversation like any other messages.
              module EndUserTargetContextMode
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::EndUserTargetContextMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PRIVATE =
                  T.let(
                    :private,
                    Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::EndUserTargetContextMode::TaggedSymbol
                  )
                SHARED =
                  T.let(
                    :shared,
                    Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::EndUserTargetContextMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::AI::AssistantTool::Transfer::Transfer::WarmTransferAcceptance::EndUserTargetContextMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end
        end

        class Invite < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::Invite,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::AI::AssistantTool::Invite::Invite) }
          attr_reader :invite

          sig do
            params(
              invite: Telnyx::AI::AssistantTool::Invite::Invite::OrHash
            ).void
          end
          attr_writer :invite

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          sig do
            params(
              invite: Telnyx::AI::AssistantTool::Invite::Invite::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            invite:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :invite
          )
          end

          sig do
            override.returns(
              {
                invite: Telnyx::AI::AssistantTool::Invite::Invite,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end

          class Invite < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::AssistantTool::Invite::Invite,
                  Telnyx::Internal::AnyHash
                )
              end

            # Number or SIP URI placing the call.
            sig { returns(String) }
            attr_accessor :from

            # Custom headers to be added to the SIP INVITE for the invite command.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Telnyx::AI::AssistantTool::Invite::Invite::CustomHeader
                  ]
                )
              )
            end
            attr_reader :custom_headers

            sig do
              params(
                custom_headers:
                  T::Array[
                    Telnyx::AI::AssistantTool::Invite::Invite::CustomHeader::OrHash
                  ]
              ).void
            end
            attr_writer :custom_headers

            # The different possible targets of the invite. The assistant will be able to
            # choose one of the targets to invite to the call. This can also be a dynamic
            # variable string like `{{ targets }}` where `targets` is returned by the dynamic
            # variables webhook and resolves to an array of target objects at runtime. If
            # omitted or null, the invite tool can still be configured and targets may be
            # supplied dynamically at runtime.
            sig do
              returns(
                T.nilable(
                  Telnyx::AI::AssistantTool::Invite::Invite::Targets::Variants
                )
              )
            end
            attr_accessor :targets

            # Configuration for voicemail detection (AMD - Answering Machine Detection) on the
            # invited call.
            sig do
              returns(
                T.nilable(
                  Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection
                )
              )
            end
            attr_reader :voicemail_detection

            sig do
              params(
                voicemail_detection:
                  Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OrHash
              ).void
            end
            attr_writer :voicemail_detection

            sig do
              params(
                from: String,
                custom_headers:
                  T::Array[
                    Telnyx::AI::AssistantTool::Invite::Invite::CustomHeader::OrHash
                  ],
                targets:
                  T.nilable(
                    Telnyx::AI::AssistantTool::Invite::Invite::Targets::Variants
                  ),
                voicemail_detection:
                  Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # Number or SIP URI placing the call.
              from:,
              # Custom headers to be added to the SIP INVITE for the invite command.
              custom_headers: nil,
              # The different possible targets of the invite. The assistant will be able to
              # choose one of the targets to invite to the call. This can also be a dynamic
              # variable string like `{{ targets }}` where `targets` is returned by the dynamic
              # variables webhook and resolves to an array of target objects at runtime. If
              # omitted or null, the invite tool can still be configured and targets may be
              # supplied dynamically at runtime.
              targets: nil,
              # Configuration for voicemail detection (AMD - Answering Machine Detection) on the
              # invited call.
              voicemail_detection: nil
            )
            end

            sig do
              override.returns(
                {
                  from: String,
                  custom_headers:
                    T::Array[
                      Telnyx::AI::AssistantTool::Invite::Invite::CustomHeader
                    ],
                  targets:
                    T.nilable(
                      Telnyx::AI::AssistantTool::Invite::Invite::Targets::Variants
                    ),
                  voicemail_detection:
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection
                }
              )
            end
            def to_hash
            end

            class CustomHeader < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Invite::Invite::CustomHeader,
                    Telnyx::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              # The value of the header. Note that we support mustache templating for the value.
              # For example you can use
              # `{{#integration_secret}}test-secret{{/integration_secret}}` to pass the value of
              # the integration secret.
              sig { returns(T.nilable(String)) }
              attr_reader :value

              sig { params(value: String).void }
              attr_writer :value

              sig do
                params(name: String, value: String).returns(T.attached_class)
              end
              def self.new(
                name: nil,
                # The value of the header. Note that we support mustache templating for the value.
                # For example you can use
                # `{{#integration_secret}}test-secret{{/integration_secret}}` to pass the value of
                # the integration secret.
                value: nil
              )
              end

              sig { override.returns({ name: String, value: String }) }
              def to_hash
              end
            end

            # The different possible targets of the invite. The assistant will be able to
            # choose one of the targets to invite to the call. This can also be a dynamic
            # variable string like `{{ targets }}` where `targets` is returned by the dynamic
            # variables webhook and resolves to an array of target objects at runtime. If
            # omitted or null, the invite tool can still be configured and targets may be
            # supplied dynamically at runtime.
            module Targets
              extend Telnyx::Internal::Type::Union

              Variants =
                T.type_alias do
                  T.any(
                    T::Array[
                      Telnyx::AI::AssistantTool::Invite::Invite::Targets::TargetsList
                    ],
                    String
                  )
                end

              class TargetsList < Telnyx::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Telnyx::AI::AssistantTool::Invite::Invite::Targets::TargetsList,
                      Telnyx::Internal::AnyHash
                    )
                  end

                # The destination number or SIP URI of the call.
                sig { returns(String) }
                attr_accessor :to

                # The name of the target.
                sig { returns(T.nilable(String)) }
                attr_reader :name

                sig { params(name: String).void }
                attr_writer :name

                sig do
                  params(to: String, name: String).returns(T.attached_class)
                end
                def self.new(
                  # The destination number or SIP URI of the call.
                  to:,
                  # The name of the target.
                  name: nil
                )
                end

                sig { override.returns({ to: String, name: String }) }
                def to_hash
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::AssistantTool::Invite::Invite::Targets::Variants
                  ]
                )
              end
              def self.variants
              end

              TargetsListArray =
                T.let(
                  Telnyx::Internal::Type::ArrayOf[
                    Telnyx::AI::AssistantTool::Invite::Invite::Targets::TargetsList
                  ],
                  Telnyx::Internal::Type::Converter
                )
            end

            class VoicemailDetection < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection,
                    Telnyx::Internal::AnyHash
                  )
                end

              # The AMD detection mode to use. 'premium' enables premium answering machine
              # detection. 'disabled' turns off AMD detection.
              sig do
                returns(
                  T.nilable(
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::DetectionMode::OrSymbol
                  )
                )
              end
              attr_reader :detection_mode

              sig do
                params(
                  detection_mode:
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::DetectionMode::OrSymbol
                ).void
              end
              attr_writer :detection_mode

              # Action to take when voicemail is detected on the invited call.
              sig do
                returns(
                  T.nilable(
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected
                  )
                )
              end
              attr_reader :on_voicemail_detected

              sig do
                params(
                  on_voicemail_detected:
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected::OrHash
                ).void
              end
              attr_writer :on_voicemail_detected

              # Configuration for voicemail detection (AMD - Answering Machine Detection) on the
              # invited call.
              sig do
                params(
                  detection_mode:
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::DetectionMode::OrSymbol,
                  on_voicemail_detected:
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                # The AMD detection mode to use. 'premium' enables premium answering machine
                # detection. 'disabled' turns off AMD detection.
                detection_mode: nil,
                # Action to take when voicemail is detected on the invited call.
                on_voicemail_detected: nil
              )
              end

              sig do
                override.returns(
                  {
                    detection_mode:
                      Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::DetectionMode::OrSymbol,
                    on_voicemail_detected:
                      Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected
                  }
                )
              end
              def to_hash
              end

              # The AMD detection mode to use. 'premium' enables premium answering machine
              # detection. 'disabled' turns off AMD detection.
              module DetectionMode
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::DetectionMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DISABLED =
                  T.let(
                    :disabled,
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::DetectionMode::TaggedSymbol
                  )
                PREMIUM =
                  T.let(
                    :premium,
                    Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::DetectionMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::DetectionMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class OnVoicemailDetected < Telnyx::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected,
                      Telnyx::Internal::AnyHash
                    )
                  end

                # The action to take when voicemail is detected.
                sig do
                  returns(
                    T.nilable(
                      Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected::Action::OrSymbol
                    )
                  )
                end
                attr_reader :action

                sig do
                  params(
                    action:
                      Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected::Action::OrSymbol
                  ).void
                end
                attr_writer :action

                # Action to take when voicemail is detected on the invited call.
                sig do
                  params(
                    action:
                      Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected::Action::OrSymbol
                  ).returns(T.attached_class)
                end
                def self.new(
                  # The action to take when voicemail is detected.
                  action: nil
                )
                end

                sig do
                  override.returns(
                    {
                      action:
                        Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected::Action::OrSymbol
                    }
                  )
                end
                def to_hash
                end

                # The action to take when voicemail is detected.
                module Action
                  extend Telnyx::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected::Action
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  STOP_INVITE =
                    T.let(
                      :stop_invite,
                      Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected::Action::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Telnyx::AI::AssistantTool::Invite::Invite::VoicemailDetection::OnVoicemailDetected::Action::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end
          end
        end

        class Refer < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Telnyx::AI::AssistantTool::Refer, Telnyx::Internal::AnyHash)
            end

          sig { returns(Telnyx::AI::AssistantTool::Refer::Refer) }
          attr_reader :refer

          sig do
            params(refer: Telnyx::AI::AssistantTool::Refer::Refer::OrHash).void
          end
          attr_writer :refer

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          sig do
            params(
              refer: Telnyx::AI::AssistantTool::Refer::Refer::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            refer:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :refer
          )
          end

          sig do
            override.returns(
              {
                refer: Telnyx::AI::AssistantTool::Refer::Refer,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end

          class Refer < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::AssistantTool::Refer::Refer,
                  Telnyx::Internal::AnyHash
                )
              end

            # The different possible targets of the SIP refer. The assistant will be able to
            # choose one of the targets to refer the call to.
            sig do
              returns(T::Array[Telnyx::AI::AssistantTool::Refer::Refer::Target])
            end
            attr_accessor :targets

            # Custom headers to be added to the SIP REFER.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Telnyx::AI::AssistantTool::Refer::Refer::CustomHeader
                  ]
                )
              )
            end
            attr_reader :custom_headers

            sig do
              params(
                custom_headers:
                  T::Array[
                    Telnyx::AI::AssistantTool::Refer::Refer::CustomHeader::OrHash
                  ]
              ).void
            end
            attr_writer :custom_headers

            # SIP headers to be added to the SIP REFER. Currently only User-to-User and
            # Diversion headers are supported.
            sig do
              returns(
                T.nilable(
                  T::Array[Telnyx::AI::AssistantTool::Refer::Refer::SipHeader]
                )
              )
            end
            attr_reader :sip_headers

            sig do
              params(
                sip_headers:
                  T::Array[
                    Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::OrHash
                  ]
              ).void
            end
            attr_writer :sip_headers

            sig do
              params(
                targets:
                  T::Array[
                    Telnyx::AI::AssistantTool::Refer::Refer::Target::OrHash
                  ],
                custom_headers:
                  T::Array[
                    Telnyx::AI::AssistantTool::Refer::Refer::CustomHeader::OrHash
                  ],
                sip_headers:
                  T::Array[
                    Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # The different possible targets of the SIP refer. The assistant will be able to
              # choose one of the targets to refer the call to.
              targets:,
              # Custom headers to be added to the SIP REFER.
              custom_headers: nil,
              # SIP headers to be added to the SIP REFER. Currently only User-to-User and
              # Diversion headers are supported.
              sip_headers: nil
            )
            end

            sig do
              override.returns(
                {
                  targets:
                    T::Array[Telnyx::AI::AssistantTool::Refer::Refer::Target],
                  custom_headers:
                    T::Array[
                      Telnyx::AI::AssistantTool::Refer::Refer::CustomHeader
                    ],
                  sip_headers:
                    T::Array[Telnyx::AI::AssistantTool::Refer::Refer::SipHeader]
                }
              )
            end
            def to_hash
            end

            class Target < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Refer::Refer::Target,
                    Telnyx::Internal::AnyHash
                  )
                end

              # The name of the target.
              sig { returns(String) }
              attr_accessor :name

              # The SIP URI to which the call will be referred.
              sig { returns(String) }
              attr_accessor :sip_address

              # SIP Authentication password used for SIP challenges.
              sig { returns(T.nilable(String)) }
              attr_reader :sip_auth_password

              sig { params(sip_auth_password: String).void }
              attr_writer :sip_auth_password

              # SIP Authentication username used for SIP challenges.
              sig { returns(T.nilable(String)) }
              attr_reader :sip_auth_username

              sig { params(sip_auth_username: String).void }
              attr_writer :sip_auth_username

              sig do
                params(
                  name: String,
                  sip_address: String,
                  sip_auth_password: String,
                  sip_auth_username: String
                ).returns(T.attached_class)
              end
              def self.new(
                # The name of the target.
                name:,
                # The SIP URI to which the call will be referred.
                sip_address:,
                # SIP Authentication password used for SIP challenges.
                sip_auth_password: nil,
                # SIP Authentication username used for SIP challenges.
                sip_auth_username: nil
              )
              end

              sig do
                override.returns(
                  {
                    name: String,
                    sip_address: String,
                    sip_auth_password: String,
                    sip_auth_username: String
                  }
                )
              end
              def to_hash
              end
            end

            class CustomHeader < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Refer::Refer::CustomHeader,
                    Telnyx::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              # The value of the header. Note that we support mustache templating for the value.
              # For example you can use
              # `{{#integration_secret}}test-secret{{/integration_secret}}` to pass the value of
              # the integration secret.
              sig { returns(T.nilable(String)) }
              attr_reader :value

              sig { params(value: String).void }
              attr_writer :value

              sig do
                params(name: String, value: String).returns(T.attached_class)
              end
              def self.new(
                name: nil,
                # The value of the header. Note that we support mustache templating for the value.
                # For example you can use
                # `{{#integration_secret}}test-secret{{/integration_secret}}` to pass the value of
                # the integration secret.
                value: nil
              )
              end

              sig { override.returns({ name: String, value: String }) }
              def to_hash
              end
            end

            class SipHeader < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::AI::AssistantTool::Refer::Refer::SipHeader,
                    Telnyx::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::Name::OrSymbol
                  )
                )
              end
              attr_reader :name

              sig do
                params(
                  name:
                    Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::Name::OrSymbol
                ).void
              end
              attr_writer :name

              # The value of the header. Note that we support mustache templating for the value.
              # For example you can use
              # `{{#integration_secret}}test-secret{{/integration_secret}}` to pass the value of
              # the integration secret.
              sig { returns(T.nilable(String)) }
              attr_reader :value

              sig { params(value: String).void }
              attr_writer :value

              sig do
                params(
                  name:
                    Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::Name::OrSymbol,
                  value: String
                ).returns(T.attached_class)
              end
              def self.new(
                name: nil,
                # The value of the header. Note that we support mustache templating for the value.
                # For example you can use
                # `{{#integration_secret}}test-secret{{/integration_secret}}` to pass the value of
                # the integration secret.
                value: nil
              )
              end

              sig do
                override.returns(
                  {
                    name:
                      Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::Name::OrSymbol,
                    value: String
                  }
                )
              end
              def to_hash
              end

              module Name
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::Name
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                USER_TO_USER =
                  T.let(
                    :"User-to-User",
                    Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::Name::TaggedSymbol
                  )
                DIVERSION =
                  T.let(
                    :Diversion,
                    Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::Name::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::AI::AssistantTool::Refer::Refer::SipHeader::Name::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end
        end

        class SendDtmf < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::SendDtmf,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(T::Hash[Symbol, T.anything]) }
          attr_accessor :send_dtmf

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          sig do
            params(
              send_dtmf: T::Hash[Symbol, T.anything],
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            send_dtmf:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :send_dtmf
          )
          end

          sig do
            override.returns(
              {
                send_dtmf: T::Hash[Symbol, T.anything],
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end
        end

        class SendMessage < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::SendMessage,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::AI::AssistantTool::SendMessage::SendMessage) }
          attr_reader :send_message

          sig do
            params(
              send_message:
                Telnyx::AI::AssistantTool::SendMessage::SendMessage::OrHash
            ).void
          end
          attr_writer :send_message

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          # The send_message tool allows the assistant to send SMS or MMS messages to the
          # end user. The 'to' and 'from' addresses are automatically determined from the
          # conversation context, and the message text is generated by the assistant unless
          # a message_template is provided for runtime variable substitution.
          sig do
            params(
              send_message:
                Telnyx::AI::AssistantTool::SendMessage::SendMessage::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            send_message:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :send_message
          )
          end

          sig do
            override.returns(
              {
                send_message:
                  Telnyx::AI::AssistantTool::SendMessage::SendMessage,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end

          class SendMessage < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::AssistantTool::SendMessage::SendMessage,
                  Telnyx::Internal::AnyHash
                )
              end

            # Optional message template with dynamic variable support using mustache syntax
            # (e.g., {{variable_name}}). When set, the assistant will use this template for
            # the SMS body instead of generating one. Dynamic variables like
            # {{telnyx_end_user_target}}, {{telnyx_agent_target}}, and custom webhook-provided
            # variables will be resolved at runtime.
            sig { returns(T.nilable(String)) }
            attr_accessor :message_template

            sig do
              params(message_template: T.nilable(String)).returns(
                T.attached_class
              )
            end
            def self.new(
              # Optional message template with dynamic variable support using mustache syntax
              # (e.g., {{variable_name}}). When set, the assistant will use this template for
              # the SMS body instead of generating one. Dynamic variables like
              # {{telnyx_end_user_target}}, {{telnyx_agent_target}}, and custom webhook-provided
              # variables will be resolved at runtime.
              message_template: nil
            )
            end

            sig { override.returns({ message_template: T.nilable(String) }) }
            def to_hash
            end
          end
        end

        class SkipTurn < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::SkipTurn,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::AI::AssistantTool::SkipTurn::SkipTurn) }
          attr_reader :skip_turn

          sig do
            params(
              skip_turn: Telnyx::AI::AssistantTool::SkipTurn::SkipTurn::OrHash
            ).void
          end
          attr_writer :skip_turn

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          sig do
            params(
              skip_turn: Telnyx::AI::AssistantTool::SkipTurn::SkipTurn::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            skip_turn:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :skip_turn
          )
          end

          sig do
            override.returns(
              {
                skip_turn: Telnyx::AI::AssistantTool::SkipTurn::SkipTurn,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end

          class SkipTurn < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::AssistantTool::SkipTurn::SkipTurn,
                  Telnyx::Internal::AnyHash
                )
              end

            # The description of the function that will be passed to the assistant.
            sig { returns(T.nilable(String)) }
            attr_reader :description

            sig { params(description: String).void }
            attr_writer :description

            sig { params(description: String).returns(T.attached_class) }
            def self.new(
              # The description of the function that will be passed to the assistant.
              description: nil
            )
            end

            sig { override.returns({ description: String }) }
            def to_hash
            end
          end
        end

        class Vision < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::Vision,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          sig { returns(T.nilable(Telnyx::AI::VisionToolParams)) }
          attr_reader :vision

          sig { params(vision: Telnyx::AI::VisionToolParams::OrHash).void }
          attr_writer :vision

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          # Lets the assistant look at recent image frames the client sent into the
          # conversation (for example webcam or screen-share frames). Frames are sent with
          # `conversation.item.create` and `item.buffer: true`; they never trigger a
          # response on their own. The assistant decides when to look and which frames it
          # needs. Requires a model that supports image input.
          sig do
            params(
              shared: T::Boolean,
              vision: Telnyx::AI::VisionToolParams::OrHash,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            vision: nil,
            type: :vision
          )
          end

          sig do
            override.returns(
              {
                type: Symbol,
                shared: T::Boolean,
                vision: Telnyx::AI::VisionToolParams
              }
            )
          end
          def to_hash
          end
        end

        class Pay < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Telnyx::AI::AssistantTool::Pay, Telnyx::Internal::AnyHash)
            end

          sig { returns(Telnyx::AI::PayToolParams) }
          attr_reader :pay

          sig { params(pay: Telnyx::AI::PayToolParams::OrHash).void }
          attr_writer :pay

          sig { returns(Symbol) }
          attr_accessor :type

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          # The pay tool allows the assistant to collect card payments from the caller via
          # DTMF during the conversation. Recording is automatically paused while the pay
          # tool is active and resumes when the payment flow completes. The connector_name
          # must reference a pay connector configured in the Telnyx API.
          sig do
            params(
              pay: Telnyx::AI::PayToolParams::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            pay:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :pay
          )
          end

          sig do
            override.returns(
              {
                pay: Telnyx::AI::PayToolParams,
                type: Symbol,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end
        end

        class UpdateDynamicVariables < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::AssistantTool::UpdateDynamicVariables,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # Configuration for an update_dynamic_variables tool.
          sig { returns(Telnyx::AI::UpdateDynamicVariablesToolParams) }
          attr_reader :update_dynamic_variables

          sig do
            params(
              update_dynamic_variables:
                Telnyx::AI::UpdateDynamicVariablesToolParams::OrHash
            ).void
          end
          attr_writer :update_dynamic_variables

          # Whether this tool comes from the shared Tools Library. Responses merge shared
          # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
          # Read-only: set by the server, not accepted in requests. When updating an
          # assistant, omit `shared: true` tools from the request `tools` array and manage
          # them through `tool_ids` instead — re-sending their definitions creates an inline
          # duplicate (rejected with error code 10015 when the type allows only one instance
          # per assistant).
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :shared

          sig { params(shared: T::Boolean).void }
          attr_writer :shared

          # The update_dynamic_variables tool lets the assistant write values into the
          # conversation's dynamic-variables context during the call. Updated variables are
          # available to later `{{variable}}` interpolation (prompts, speak nodes, message
          # templates) and to flow edge conditions. Declare each variable the assistant is
          # allowed to set under `updatable_variables`.
          sig do
            params(
              update_dynamic_variables:
                Telnyx::AI::UpdateDynamicVariablesToolParams::OrHash,
              shared: T::Boolean,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Configuration for an update_dynamic_variables tool.
            update_dynamic_variables:,
            # Whether this tool comes from the shared Tools Library. Responses merge shared
            # tools into `tools` with `shared: true`; inline tools carry `shared: false`.
            # Read-only: set by the server, not accepted in requests. When updating an
            # assistant, omit `shared: true` tools from the request `tools` array and manage
            # them through `tool_ids` instead — re-sending their definitions creates an inline
            # duplicate (rejected with error code 10015 when the type allows only one instance
            # per assistant).
            shared: nil,
            type: :update_dynamic_variables
          )
          end

          sig do
            override.returns(
              {
                type: Symbol,
                update_dynamic_variables:
                  Telnyx::AI::UpdateDynamicVariablesToolParams,
                shared: T::Boolean
              }
            )
          end
          def to_hash
          end
        end

        sig { override.returns(T::Array[Telnyx::AI::AssistantTool::Variants]) }
        def self.variants
        end
      end
    end
  end
end
