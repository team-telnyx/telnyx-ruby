# frozen_string_literal: true

module Telnyx
  [Telnyx::Internal::Type::BaseModel, *Telnyx::Internal::Type::BaseModel.subclasses].each do |cls|
    cls.define_sorbet_constant!(:OrHash) { T.type_alias { T.any(cls, Telnyx::Internal::AnyHash) } }
  end

  Telnyx::Internal::Util.walk_namespaces(Telnyx::Models).each do |mod|
    case mod
    in Telnyx::Internal::Type::Enum | Telnyx::Internal::Type::Union
      mod.constants.each do |name|
        case mod.const_get(name)
        in true | false
          mod.define_sorbet_constant!(:TaggedBoolean) { T.type_alias { T::Boolean } }
          mod.define_sorbet_constant!(:OrBoolean) { T.type_alias { T::Boolean } }
        in Integer
          mod.define_sorbet_constant!(:TaggedInteger) { T.type_alias { Integer } }
          mod.define_sorbet_constant!(:OrInteger) { T.type_alias { Integer } }
        in Float
          mod.define_sorbet_constant!(:TaggedFloat) { T.type_alias { Float } }
          mod.define_sorbet_constant!(:OrFloat) { T.type_alias { Float } }
        in Symbol
          mod.define_sorbet_constant!(:TaggedSymbol) { T.type_alias { Symbol } }
          mod.define_sorbet_constant!(:OrSymbol) { T.type_alias { T.any(Symbol, String) } }
        else
        end
      end
    else
    end
  end

  Telnyx::Internal::Util.walk_namespaces(Telnyx::Models)
                        .lazy
                        .grep(Telnyx::Internal::Type::Union)
                        .each do |mod|
    const = :Variants
    next if mod.sorbet_constant_defined?(const)

    mod.define_sorbet_constant!(const) { T.type_alias { mod.to_sorbet_type } }
  end

  AccessIPAddressCreateParams = Telnyx::Models::AccessIPAddressCreateParams

  AccessIPAddressDeleteParams = Telnyx::Models::AccessIPAddressDeleteParams

  AccessIPAddressListParams = Telnyx::Models::AccessIPAddressListParams

  AccessIPAddressResponse = Telnyx::Models::AccessIPAddressResponse

  AccessIPAddressRetrieveParams = Telnyx::Models::AccessIPAddressRetrieveParams

  AccessIPRange = Telnyx::Models::AccessIPRange

  AccessIPRangeCreateParams = Telnyx::Models::AccessIPRangeCreateParams

  AccessIPRangeDeleteParams = Telnyx::Models::AccessIPRangeDeleteParams

  AccessIPRangeListParams = Telnyx::Models::AccessIPRangeListParams

  Actions = Telnyx::Models::Actions

  Address = Telnyx::Models::Address

  AddressCreateParams = Telnyx::Models::AddressCreateParams

  AddressDeleteParams = Telnyx::Models::AddressDeleteParams

  Addresses = Telnyx::Models::Addresses

  AddressListParams = Telnyx::Models::AddressListParams

  AddressRetrieveParams = Telnyx::Models::AddressRetrieveParams

  AdvancedOrder = Telnyx::Models::AdvancedOrder

  AdvancedOrderCreateParams = Telnyx::Models::AdvancedOrderCreateParams

  AdvancedOrderListParams = Telnyx::Models::AdvancedOrderListParams

  AdvancedOrderRequest = Telnyx::Models::AdvancedOrderRequest

  AdvancedOrderRetrieveParams = Telnyx::Models::AdvancedOrderRetrieveParams

  AdvancedOrderUpdateRequirementGroupParams = Telnyx::Models::AdvancedOrderUpdateRequirementGroupParams

  AgentGateway = Telnyx::Models::AgentGateway

  AgentGatewayCreateParams = Telnyx::Models::AgentGatewayCreateParams

  AgentGatewayDeleteParams = Telnyx::Models::AgentGatewayDeleteParams

  AgentGatewayListParams = Telnyx::Models::AgentGatewayListParams

  AgentGatewayResponse = Telnyx::Models::AgentGatewayResponse

  AgentGatewayRetrieveModelsParams = Telnyx::Models::AgentGatewayRetrieveModelsParams

  AgentGatewayRetrieveParams = Telnyx::Models::AgentGatewayRetrieveParams

  AgentGatewayRetrieveSpendLogsParams = Telnyx::Models::AgentGatewayRetrieveSpendLogsParams

  AgentGateways = Telnyx::Models::AgentGateways

  AgentRepoRetrieveEventsParams = Telnyx::Models::AgentRepoRetrieveEventsParams

  AgentRepos = Telnyx::Models::AgentRepos

  AI = Telnyx::Models::AI

  AIRetrieveConversationHistoriesParams = Telnyx::Models::AIRetrieveConversationHistoriesParams

  AIRetrieveSandboxAccessParams = Telnyx::Models::AIRetrieveSandboxAccessParams

  AIRetrieveSandboxGPUTypesParams = Telnyx::Models::AIRetrieveSandboxGPUTypesParams

  AISummarizeParams = Telnyx::Models::AISummarizeParams

  AlphanumericSenderID = Telnyx::Models::AlphanumericSenderID

  AlphanumericSenderIDCreateParams = Telnyx::Models::AlphanumericSenderIDCreateParams

  AlphanumericSenderIDDeleteParams = Telnyx::Models::AlphanumericSenderIDDeleteParams

  AlphanumericSenderIDListParams = Telnyx::Models::AlphanumericSenderIDListParams

  AlphanumericSenderIDRetrieveParams = Telnyx::Models::AlphanumericSenderIDRetrieveParams

  AnchorsiteOverride = Telnyx::Models::AnchorsiteOverride

  APIError = Telnyx::Models::APIError

  ArtifactCompletedWebhookEvent = Telnyx::Models::ArtifactCompletedWebhookEvent

  ArtifactDownloadRetrieveParams = Telnyx::Models::ArtifactDownloadRetrieveParams

  ArtifactFailedWebhookEvent = Telnyx::Models::ArtifactFailedWebhookEvent

  AttachmentRequest = Telnyx::Models::AttachmentRequest

  Attempt = Telnyx::Models::Attempt

  AudioWatermarkDetectionCreateParams = Telnyx::Models::AudioWatermarkDetectionCreateParams

  AuditEventListParams = Telnyx::Models::AuditEventListParams

  AuthenticationProvider = Telnyx::Models::AuthenticationProvider

  AuthenticationProviderCreateParams = Telnyx::Models::AuthenticationProviderCreateParams

  AuthenticationProviderDeleteParams = Telnyx::Models::AuthenticationProviderDeleteParams

  AuthenticationProviderListParams = Telnyx::Models::AuthenticationProviderListParams

  AuthenticationProviderRetrieveParams = Telnyx::Models::AuthenticationProviderRetrieveParams

  AuthenticationProviderUpdateParams = Telnyx::Models::AuthenticationProviderUpdateParams

  AvailablePhoneNumberBlockListParams = Telnyx::Models::AvailablePhoneNumberBlockListParams

  AvailablePhoneNumberListParams = Telnyx::Models::AvailablePhoneNumberListParams

  AvailablePhoneNumbersMetadata = Telnyx::Models::AvailablePhoneNumbersMetadata

  AvailableService = Telnyx::Models::AvailableService

  AzureConfigurationData = Telnyx::Models::AzureConfigurationData

  AzureVoiceSettings = Telnyx::Models::AzureVoiceSettings

  BalanceRetrieveParams = Telnyx::Models::BalanceRetrieveParams

  BillingContact = Telnyx::Models::BillingContact

  BillingGroup = Telnyx::Models::BillingGroup

  BillingGroupCreateParams = Telnyx::Models::BillingGroupCreateParams

  BillingGroupDeleteParams = Telnyx::Models::BillingGroupDeleteParams

  BillingGroupListParams = Telnyx::Models::BillingGroupListParams

  BillingGroupRetrieveParams = Telnyx::Models::BillingGroupRetrieveParams

  BillingGroupUpdateParams = Telnyx::Models::BillingGroupUpdateParams

  BookAppointmentTool = Telnyx::Models::BookAppointmentTool

  BookAppointmentToolParams = Telnyx::Models::BookAppointmentToolParams

  BotChallengeCreateParams = Telnyx::Models::BotChallengeCreateParams

  BotSessionListParams = Telnyx::Models::BotSessionListParams

  BotSignupCreateParams = Telnyx::Models::BotSignupCreateParams

  BpoAuthorizationInput = Telnyx::Models::BpoAuthorizationInput

  BrandedCallingPaginationMeta = Telnyx::Models::BrandedCallingPaginationMeta

  BrowserSessionCreateParams = Telnyx::Models::BrowserSessionCreateParams

  BrowserSessionDeleteParams = Telnyx::Models::BrowserSessionDeleteParams

  BrowserSessionListParams = Telnyx::Models::BrowserSessionListParams

  BrowserSessionRetrieveArtifactParams = Telnyx::Models::BrowserSessionRetrieveArtifactParams

  BrowserSessionRetrieveParams = Telnyx::Models::BrowserSessionRetrieveParams

  BrowserSessions = Telnyx::Models::BrowserSessions

  BulkMessagingSettingsUpdatePhoneNumbers = Telnyx::Models::BulkMessagingSettingsUpdatePhoneNumbers

  BulkSimCardActionDetailed = Telnyx::Models::BulkSimCardActionDetailed

  BulkSimCardActionListParams = Telnyx::Models::BulkSimCardActionListParams

  BulkSimCardActionRetrieveParams = Telnyx::Models::BulkSimCardActionRetrieveParams

  BundlePricing = Telnyx::Models::BundlePricing

  CalendarConnection = Telnyx::Models::CalendarConnection

  CalendarConnectionCreateParams = Telnyx::Models::CalendarConnectionCreateParams

  CalendarConnectionDeleteParams = Telnyx::Models::CalendarConnectionDeleteParams

  CalendarConnectionListParams = Telnyx::Models::CalendarConnectionListParams

  CalendarConnectionResponse = Telnyx::Models::CalendarConnectionResponse

  CalendarConnectionRetrieveParams = Telnyx::Models::CalendarConnectionRetrieveParams

  CalendarConnections = Telnyx::Models::CalendarConnections

  CalendarConnectionUpdateParams = Telnyx::Models::CalendarConnectionUpdateParams

  CallAIGatherEnded = Telnyx::Models::CallAIGatherEnded

  CallAIGatherEndedWebhookEvent = Telnyx::Models::CallAIGatherEndedWebhookEvent

  CallAIGatherMessageHistoryUpdated = Telnyx::Models::CallAIGatherMessageHistoryUpdated

  CallAIGatherMessageHistoryUpdatedWebhookEvent =
    Telnyx::Models::CallAIGatherMessageHistoryUpdatedWebhookEvent

  CallAIGatherPartialResults = Telnyx::Models::CallAIGatherPartialResults

  CallAIGatherPartialResultsWebhookEvent = Telnyx::Models::CallAIGatherPartialResultsWebhookEvent

  CallAnalyzedWebhookEvent = Telnyx::Models::CallAnalyzedWebhookEvent

  CallAnswered = Telnyx::Models::CallAnswered

  CallAnsweredWebhookEvent = Telnyx::Models::CallAnsweredWebhookEvent

  CallAssistantRequest = Telnyx::Models::CallAssistantRequest

  CallBridged = Telnyx::Models::CallBridged

  CallBridgedWebhookEvent = Telnyx::Models::CallBridgedWebhookEvent

  CallControlApplication = Telnyx::Models::CallControlApplication

  CallControlApplicationCreateParams = Telnyx::Models::CallControlApplicationCreateParams

  CallControlApplicationDeleteParams = Telnyx::Models::CallControlApplicationDeleteParams

  CallControlApplicationInbound = Telnyx::Models::CallControlApplicationInbound

  CallControlApplicationListParams = Telnyx::Models::CallControlApplicationListParams

  CallControlApplicationOutbound = Telnyx::Models::CallControlApplicationOutbound

  CallControlApplicationRetrieveParams = Telnyx::Models::CallControlApplicationRetrieveParams

  CallControlApplicationUpdateParams = Telnyx::Models::CallControlApplicationUpdateParams

  CallControlBucketIDs = Telnyx::Models::CallControlBucketIDs

  CallControlRetrievalTool = Telnyx::Models::CallControlRetrievalTool

  CallConversationCreatedWebhookEvent = Telnyx::Models::CallConversationCreatedWebhookEvent

  CallConversationEnded = Telnyx::Models::CallConversationEnded

  CallConversationEndedWebhookEvent = Telnyx::Models::CallConversationEndedWebhookEvent

  CallConversationInsightsGenerated = Telnyx::Models::CallConversationInsightsGenerated

  CallConversationInsightsGeneratedWebhookEvent =
    Telnyx::Models::CallConversationInsightsGeneratedWebhookEvent

  CallConversationMessagesAddedWebhookEvent = Telnyx::Models::CallConversationMessagesAddedWebhookEvent

  CallConversationStartFailedWebhookEvent = Telnyx::Models::CallConversationStartFailedWebhookEvent

  CallCostWebhookEvent = Telnyx::Models::CallCostWebhookEvent

  CallDeepfakeDetectionErrorWebhookEvent = Telnyx::Models::CallDeepfakeDetectionErrorWebhookEvent

  CallDeepfakeDetectionResultWebhookEvent = Telnyx::Models::CallDeepfakeDetectionResultWebhookEvent

  CallDialParams = Telnyx::Models::CallDialParams

  CallDtmfReceived = Telnyx::Models::CallDtmfReceived

  CallDtmfReceivedWebhookEvent = Telnyx::Models::CallDtmfReceivedWebhookEvent

  CallEnqueued = Telnyx::Models::CallEnqueued

  CallEnqueuedWebhookEvent = Telnyx::Models::CallEnqueuedWebhookEvent

  CallEventListParams = Telnyx::Models::CallEventListParams

  CallForkStarted = Telnyx::Models::CallForkStarted

  CallForkStartedWebhookEvent = Telnyx::Models::CallForkStartedWebhookEvent

  CallForkStopped = Telnyx::Models::CallForkStopped

  CallForkStoppedWebhookEvent = Telnyx::Models::CallForkStoppedWebhookEvent

  CallGatherEnded = Telnyx::Models::CallGatherEnded

  CallGatherEndedWebhookEvent = Telnyx::Models::CallGatherEndedWebhookEvent

  CallHangup = Telnyx::Models::CallHangup

  CallHangupWebhookEvent = Telnyx::Models::CallHangupWebhookEvent

  CallHoldWebhookEvent = Telnyx::Models::CallHoldWebhookEvent

  CallInitiated = Telnyx::Models::CallInitiated

  CallInitiatedWebhookEvent = Telnyx::Models::CallInitiatedWebhookEvent

  CallLeftQueue = Telnyx::Models::CallLeftQueue

  CallLeftQueueWebhookEvent = Telnyx::Models::CallLeftQueueWebhookEvent

  CallMachineDetectionEnded = Telnyx::Models::CallMachineDetectionEnded

  CallMachineDetectionEndedWebhookEvent = Telnyx::Models::CallMachineDetectionEndedWebhookEvent

  CallMachineGreetingEnded = Telnyx::Models::CallMachineGreetingEnded

  CallMachineGreetingEndedWebhookEvent = Telnyx::Models::CallMachineGreetingEndedWebhookEvent

  CallMachinePremiumCallScreeningDetectedWebhookEvent =
    Telnyx::Models::CallMachinePremiumCallScreeningDetectedWebhookEvent

  CallMachinePremiumDetectionEnded = Telnyx::Models::CallMachinePremiumDetectionEnded

  CallMachinePremiumDetectionEndedWebhookEvent =
    Telnyx::Models::CallMachinePremiumDetectionEndedWebhookEvent

  CallMachinePremiumDetectionStartedWebhookEvent =
    Telnyx::Models::CallMachinePremiumDetectionStartedWebhookEvent

  CallMachinePremiumGreetingEnded = Telnyx::Models::CallMachinePremiumGreetingEnded

  CallMachinePremiumGreetingEndedWebhookEvent = Telnyx::Models::CallMachinePremiumGreetingEndedWebhookEvent

  CallPaymentCompletedWebhookEvent = Telnyx::Models::CallPaymentCompletedWebhookEvent

  CallPaymentProgressWebhookEvent = Telnyx::Models::CallPaymentProgressWebhookEvent

  CallPlaybackEnded = Telnyx::Models::CallPlaybackEnded

  CallPlaybackEndedWebhookEvent = Telnyx::Models::CallPlaybackEndedWebhookEvent

  CallPlaybackStarted = Telnyx::Models::CallPlaybackStarted

  CallPlaybackStartedWebhookEvent = Telnyx::Models::CallPlaybackStartedWebhookEvent

  CallReasonListParams = Telnyx::Models::CallReasonListParams

  CallReasonValidateParams = Telnyx::Models::CallReasonValidateParams

  CallRecordingError = Telnyx::Models::CallRecordingError

  CallRecordingErrorWebhookEvent = Telnyx::Models::CallRecordingErrorWebhookEvent

  CallRecordingSaved = Telnyx::Models::CallRecordingSaved

  CallRecordingSavedWebhookEvent = Telnyx::Models::CallRecordingSavedWebhookEvent

  CallRecordingTranscriptionSaved = Telnyx::Models::CallRecordingTranscriptionSaved

  CallRecordingTranscriptionSavedWebhookEvent = Telnyx::Models::CallRecordingTranscriptionSavedWebhookEvent

  CallReferCompleted = Telnyx::Models::CallReferCompleted

  CallReferCompletedWebhookEvent = Telnyx::Models::CallReferCompletedWebhookEvent

  CallReferFailed = Telnyx::Models::CallReferFailed

  CallReferFailedWebhookEvent = Telnyx::Models::CallReferFailedWebhookEvent

  CallReferStarted = Telnyx::Models::CallReferStarted

  CallReferStartedWebhookEvent = Telnyx::Models::CallReferStartedWebhookEvent

  CallRetrieveStatusParams = Telnyx::Models::CallRetrieveStatusParams

  Calls = Telnyx::Models::Calls

  CallSiprecFailed = Telnyx::Models::CallSiprecFailed

  CallSiprecFailedWebhookEvent = Telnyx::Models::CallSiprecFailedWebhookEvent

  CallSiprecStarted = Telnyx::Models::CallSiprecStarted

  CallSiprecStartedWebhookEvent = Telnyx::Models::CallSiprecStartedWebhookEvent

  CallSiprecStopped = Telnyx::Models::CallSiprecStopped

  CallSiprecStoppedWebhookEvent = Telnyx::Models::CallSiprecStoppedWebhookEvent

  CallSpeakEnded = Telnyx::Models::CallSpeakEnded

  CallSpeakEndedWebhookEvent = Telnyx::Models::CallSpeakEndedWebhookEvent

  CallSpeakStarted = Telnyx::Models::CallSpeakStarted

  CallSpeakStartedWebhookEvent = Telnyx::Models::CallSpeakStartedWebhookEvent

  CallStreamingFailed = Telnyx::Models::CallStreamingFailed

  CallStreamingFailedWebhookEvent = Telnyx::Models::CallStreamingFailedWebhookEvent

  CallStreamingStarted = Telnyx::Models::CallStreamingStarted

  CallStreamingStartedWebhookEvent = Telnyx::Models::CallStreamingStartedWebhookEvent

  CallStreamingStopped = Telnyx::Models::CallStreamingStopped

  CallStreamingStoppedWebhookEvent = Telnyx::Models::CallStreamingStoppedWebhookEvent

  CallUnholdWebhookEvent = Telnyx::Models::CallUnholdWebhookEvent

  CampaignStatusUpdate = Telnyx::Models::CampaignStatusUpdate

  ChannelZoneListParams = Telnyx::Models::ChannelZoneListParams

  ChannelZoneUpdateParams = Telnyx::Models::ChannelZoneUpdateParams

  ChargesBreakdownRetrieveParams = Telnyx::Models::ChargesBreakdownRetrieveParams

  ChargesSummaryRetrieveParams = Telnyx::Models::ChargesSummaryRetrieveParams

  CheckAvailabilityTool = Telnyx::Models::CheckAvailabilityTool

  CheckAvailabilityToolParams = Telnyx::Models::CheckAvailabilityToolParams

  CloudflareSyncStatus = Telnyx::Models::CloudflareSyncStatus

  Comment = Telnyx::Models::Comment

  CommentCreateParams = Telnyx::Models::CommentCreateParams

  CommentListParams = Telnyx::Models::CommentListParams

  CommentMarkAsReadParams = Telnyx::Models::CommentMarkAsReadParams

  CommentRetrieveParams = Telnyx::Models::CommentRetrieveParams

  CommunitySttEngine = Telnyx::Models::CommunitySttEngine

  CommunitySttEngineListMeta = Telnyx::Models::CommunitySttEngineListMeta

  CommunitySttEngineModel = Telnyx::Models::CommunitySttEngineModel

  CommunitySttEngineStatus = Telnyx::Models::CommunitySttEngineStatus

  CommunitySttEngineVisibility = Telnyx::Models::CommunitySttEngineVisibility

  Compute = Telnyx::Models::Compute

  ComputeRetrieveParams = Telnyx::Models::ComputeRetrieveParams

  Conference = Telnyx::Models::Conference

  ConferenceCreated = Telnyx::Models::ConferenceCreated

  ConferenceCreatedWebhookEvent = Telnyx::Models::ConferenceCreatedWebhookEvent

  ConferenceCreateParams = Telnyx::Models::ConferenceCreateParams

  ConferenceEnded = Telnyx::Models::ConferenceEnded

  ConferenceEndedWebhookEvent = Telnyx::Models::ConferenceEndedWebhookEvent

  ConferenceFloorChanged = Telnyx::Models::ConferenceFloorChanged

  ConferenceListParams = Telnyx::Models::ConferenceListParams

  ConferenceListParticipantsParams = Telnyx::Models::ConferenceListParticipantsParams

  ConferenceParticipant = Telnyx::Models::ConferenceParticipant

  ConferenceParticipantJoined = Telnyx::Models::ConferenceParticipantJoined

  ConferenceParticipantJoinedWebhookEvent = Telnyx::Models::ConferenceParticipantJoinedWebhookEvent

  ConferenceParticipantLeft = Telnyx::Models::ConferenceParticipantLeft

  ConferenceParticipantLeftWebhookEvent = Telnyx::Models::ConferenceParticipantLeftWebhookEvent

  ConferenceParticipantPlaybackEnded = Telnyx::Models::ConferenceParticipantPlaybackEnded

  ConferenceParticipantPlaybackEndedWebhookEvent =
    Telnyx::Models::ConferenceParticipantPlaybackEndedWebhookEvent

  ConferenceParticipantPlaybackStarted = Telnyx::Models::ConferenceParticipantPlaybackStarted

  ConferenceParticipantPlaybackStartedWebhookEvent =
    Telnyx::Models::ConferenceParticipantPlaybackStartedWebhookEvent

  ConferenceParticipantResource = Telnyx::Models::ConferenceParticipantResource

  ConferenceParticipantSpeakEnded = Telnyx::Models::ConferenceParticipantSpeakEnded

  ConferenceParticipantSpeakEndedWebhookEvent = Telnyx::Models::ConferenceParticipantSpeakEndedWebhookEvent

  ConferenceParticipantSpeakStarted = Telnyx::Models::ConferenceParticipantSpeakStarted

  ConferenceParticipantSpeakStartedWebhookEvent =
    Telnyx::Models::ConferenceParticipantSpeakStartedWebhookEvent

  ConferencePlaybackEnded = Telnyx::Models::ConferencePlaybackEnded

  ConferencePlaybackEndedWebhookEvent = Telnyx::Models::ConferencePlaybackEndedWebhookEvent

  ConferencePlaybackStarted = Telnyx::Models::ConferencePlaybackStarted

  ConferencePlaybackStartedWebhookEvent = Telnyx::Models::ConferencePlaybackStartedWebhookEvent

  ConferenceRecordingSaved = Telnyx::Models::ConferenceRecordingSaved

  ConferenceRecordingSavedWebhookEvent = Telnyx::Models::ConferenceRecordingSavedWebhookEvent

  ConferenceRetrieveParams = Telnyx::Models::ConferenceRetrieveParams

  ConferenceRetrieveParticipantParams = Telnyx::Models::ConferenceRetrieveParticipantParams

  Conferences = Telnyx::Models::Conferences

  ConferenceSpeakEnded = Telnyx::Models::ConferenceSpeakEnded

  ConferenceSpeakEndedWebhookEvent = Telnyx::Models::ConferenceSpeakEndedWebhookEvent

  ConferenceSpeakStarted = Telnyx::Models::ConferenceSpeakStarted

  ConferenceSpeakStartedWebhookEvent = Telnyx::Models::ConferenceSpeakStartedWebhookEvent

  ConferenceUpdateParticipantParams = Telnyx::Models::ConferenceUpdateParticipantParams

  Connection = Telnyx::Models::Connection

  ConnectionJitterBuffer = Telnyx::Models::ConnectionJitterBuffer

  ConnectionListActiveCallsParams = Telnyx::Models::ConnectionListActiveCallsParams

  ConnectionListParams = Telnyx::Models::ConnectionListParams

  ConnectionNoiseSuppression = Telnyx::Models::ConnectionNoiseSuppression

  ConnectionNoiseSuppressionDetails = Telnyx::Models::ConnectionNoiseSuppressionDetails

  ConnectionRetrieveCountParams = Telnyx::Models::ConnectionRetrieveCountParams

  ConnectionRetrieveParams = Telnyx::Models::ConnectionRetrieveParams

  ConnectionRtcpSettings = Telnyx::Models::ConnectionRtcpSettings

  ConnectionsPaginationMeta = Telnyx::Models::ConnectionsPaginationMeta

  ConsumedData = Telnyx::Models::ConsumedData

  ConversationRelayEmbeddedConfig = Telnyx::Models::ConversationRelayEmbeddedConfig

  ConversationRelayInterruptionSettings = Telnyx::Models::ConversationRelayInterruptionSettings

  ConversationRelayLanguage = Telnyx::Models::ConversationRelayLanguage

  CostInformation = Telnyx::Models::CostInformation

  CountryCoverageAPI = Telnyx::Models::CountryCoverageAPI

  CountryCoverageRetrieveCountryParams = Telnyx::Models::CountryCoverageRetrieveCountryParams

  CountryCoverageRetrieveParams = Telnyx::Models::CountryCoverageRetrieveParams

  CreateVerificationRequestSMS = Telnyx::Models::CreateVerificationRequestSMS

  CreateVerificationResponse = Telnyx::Models::CreateVerificationResponse

  CredentialConnection = Telnyx::Models::CredentialConnection

  CredentialConnectionCreateParams = Telnyx::Models::CredentialConnectionCreateParams

  CredentialConnectionDeleteParams = Telnyx::Models::CredentialConnectionDeleteParams

  CredentialConnectionListParams = Telnyx::Models::CredentialConnectionListParams

  CredentialConnectionRetrieveParams = Telnyx::Models::CredentialConnectionRetrieveParams

  CredentialConnections = Telnyx::Models::CredentialConnections

  CredentialConnectionUpdateParams = Telnyx::Models::CredentialConnectionUpdateParams

  CredentialInbound = Telnyx::Models::CredentialInbound

  CredentialOutbound = Telnyx::Models::CredentialOutbound

  CredentialsResponse = Telnyx::Models::CredentialsResponse

  Cursor = Telnyx::Models::Cursor

  CustomerServiceRecord = Telnyx::Models::CustomerServiceRecord

  CustomerServiceRecordCreateParams = Telnyx::Models::CustomerServiceRecordCreateParams

  CustomerServiceRecordListParams = Telnyx::Models::CustomerServiceRecordListParams

  CustomerServiceRecordRetrieveParams = Telnyx::Models::CustomerServiceRecordRetrieveParams

  CustomerServiceRecordVerifyPhoneNumberCoverageParams =
    Telnyx::Models::CustomerServiceRecordVerifyPhoneNumberCoverageParams

  CustomSipHeader = Telnyx::Models::CustomSipHeader

  CustomStorageConfiguration = Telnyx::Models::CustomStorageConfiguration

  CustomStorageCredentialCreateParams = Telnyx::Models::CustomStorageCredentialCreateParams

  CustomStorageCredentialDeleteParams = Telnyx::Models::CustomStorageCredentialDeleteParams

  CustomStorageCredentialRetrieveParams = Telnyx::Models::CustomStorageCredentialRetrieveParams

  CustomStorageCredentialUpdateParams = Telnyx::Models::CustomStorageCredentialUpdateParams

  DeliveryUpdateWebhookEvent = Telnyx::Models::DeliveryUpdateWebhookEvent

  DetailRecordListParams = Telnyx::Models::DetailRecordListParams

  DialMetricListParams = Telnyx::Models::DialMetricListParams

  DialogflowConfig = Telnyx::Models::DialogflowConfig

  DialogflowConnectionCreateParams = Telnyx::Models::DialogflowConnectionCreateParams

  DialogflowConnectionDeleteParams = Telnyx::Models::DialogflowConnectionDeleteParams

  DialogflowConnectionResponse = Telnyx::Models::DialogflowConnectionResponse

  DialogflowConnectionRetrieveParams = Telnyx::Models::DialogflowConnectionRetrieveParams

  DialogflowConnectionUpdateParams = Telnyx::Models::DialogflowConnectionUpdateParams

  Dir = Telnyx::Models::Dir

  DirAPI = Telnyx::Models::DirAPI

  DirBpoLoaParams = Telnyx::Models::DirBpoLoaParams

  DirDeleteParams = Telnyx::Models::DirDeleteParams

  DirList = Telnyx::Models::DirList

  DirListDocumentTypesParams = Telnyx::Models::DirListDocumentTypesParams

  DirListInfringementClaimsParams = Telnyx::Models::DirListInfringementClaimsParams

  DirListParams = Telnyx::Models::DirListParams

  DirNewLoaParams = Telnyx::Models::DirNewLoaParams

  DirRetrieveBpoAuthorizationsParams = Telnyx::Models::DirRetrieveBpoAuthorizationsParams

  DirRetrieveParams = Telnyx::Models::DirRetrieveParams

  DirStatus = Telnyx::Models::DirStatus

  DirSubmitParams = Telnyx::Models::DirSubmitParams

  DirUpdateInfringementParams = Telnyx::Models::DirUpdateInfringementParams

  DirUpdateParams = Telnyx::Models::DirUpdateParams

  DirWrapped = Telnyx::Models::DirWrapped

  DNSForwardZone = Telnyx::Models::DNSForwardZone

  DNSRecord = Telnyx::Models::DNSRecord

  DNSServer = Telnyx::Models::DNSServer

  DNSServerCreateParams = Telnyx::Models::DNSServerCreateParams

  DNSServerDeleteParams = Telnyx::Models::DNSServerDeleteParams

  DNSServerListParams = Telnyx::Models::DNSServerListParams

  DNSServerRetrieveParams = Telnyx::Models::DNSServerRetrieveParams

  DNSServerUpdateParams = Telnyx::Models::DNSServerUpdateParams

  DocReqsRequirement = Telnyx::Models::DocReqsRequirement

  DocReqsRequirementType = Telnyx::Models::DocReqsRequirementType

  DocServiceDocument = Telnyx::Models::DocServiceDocument

  DocServiceRecord = Telnyx::Models::DocServiceRecord

  Document = Telnyx::Models::Document

  DocumentDeleteParams = Telnyx::Models::DocumentDeleteParams

  DocumentDownloadParams = Telnyx::Models::DocumentDownloadParams

  DocumentGenerateDownloadLinkParams = Telnyx::Models::DocumentGenerateDownloadLinkParams

  DocumentLinkListParams = Telnyx::Models::DocumentLinkListParams

  DocumentListParams = Telnyx::Models::DocumentListParams

  DocumentRetrieveParams = Telnyx::Models::DocumentRetrieveParams

  DocumentUpdateParams = Telnyx::Models::DocumentUpdateParams

  DocumentUploadJsonParams = Telnyx::Models::DocumentUploadJsonParams

  DocumentUploadParams = Telnyx::Models::DocumentUploadParams

  DomainsTrackingSettings = Telnyx::Models::DomainsTrackingSettings

  DtmfType = Telnyx::Models::DtmfType

  DynamicEmergencyAddress = Telnyx::Models::DynamicEmergencyAddress

  DynamicEmergencyAddressCreateParams = Telnyx::Models::DynamicEmergencyAddressCreateParams

  DynamicEmergencyAddressDeleteParams = Telnyx::Models::DynamicEmergencyAddressDeleteParams

  DynamicEmergencyAddressListParams = Telnyx::Models::DynamicEmergencyAddressListParams

  DynamicEmergencyAddressRetrieveParams = Telnyx::Models::DynamicEmergencyAddressRetrieveParams

  DynamicEmergencyEndpoint = Telnyx::Models::DynamicEmergencyEndpoint

  DynamicEmergencyEndpointCreateParams = Telnyx::Models::DynamicEmergencyEndpointCreateParams

  DynamicEmergencyEndpointDeleteParams = Telnyx::Models::DynamicEmergencyEndpointDeleteParams

  DynamicEmergencyEndpointListParams = Telnyx::Models::DynamicEmergencyEndpointListParams

  DynamicEmergencyEndpointRetrieveParams = Telnyx::Models::DynamicEmergencyEndpointRetrieveParams

  Email = Telnyx::Models::Email

  EmailAddressInput = Telnyx::Models::EmailAddressInput

  EmailBlock = Telnyx::Models::EmailBlock

  EmailBlockCreateParams = Telnyx::Models::EmailBlockCreateParams

  EmailBlockDeleteParams = Telnyx::Models::EmailBlockDeleteParams

  EmailBlockListParams = Telnyx::Models::EmailBlockListParams

  EmailBlockResponse = Telnyx::Models::EmailBlockResponse

  EmailBlockRetrieveEventsParams = Telnyx::Models::EmailBlockRetrieveEventsParams

  EmailBlockRetrieveExportParams = Telnyx::Models::EmailBlockRetrieveExportParams

  EmailBlockRetrieveParams = Telnyx::Models::EmailBlockRetrieveParams

  EmailBlocks = Telnyx::Models::EmailBlocks

  EmailDmarcPolicy = Telnyx::Models::EmailDmarcPolicy

  EmailDomain = Telnyx::Models::EmailDomain

  EmailDomainCreateParams = Telnyx::Models::EmailDomainCreateParams

  EmailDomainDeleteParams = Telnyx::Models::EmailDomainDeleteParams

  EmailDomainListParams = Telnyx::Models::EmailDomainListParams

  EmailDomainResponse = Telnyx::Models::EmailDomainResponse

  EmailDomainRetrieveDNSRecordsParams = Telnyx::Models::EmailDomainRetrieveDNSRecordsParams

  EmailDomainRetrieveHealthParams = Telnyx::Models::EmailDomainRetrieveHealthParams

  EmailDomainRetrieveParams = Telnyx::Models::EmailDomainRetrieveParams

  EmailDomains = Telnyx::Models::EmailDomains

  EmailDomainStatus = Telnyx::Models::EmailDomainStatus

  EmailDomainType = Telnyx::Models::EmailDomainType

  EmailDomainUpdateParams = Telnyx::Models::EmailDomainUpdateParams

  EmailDomainVerification = Telnyx::Models::EmailDomainVerification

  EmailDomainVerifyParams = Telnyx::Models::EmailDomainVerifyParams

  EmailEventListParams = Telnyx::Models::EmailEventListParams

  EmailEventRetrieveStatsParams = Telnyx::Models::EmailEventRetrieveStatsParams

  EmailEventType = Telnyx::Models::EmailEventType

  EmailInbox = Telnyx::Models::EmailInbox

  EmailInboxCreateParams = Telnyx::Models::EmailInboxCreateParams

  EmailInboxDeleteParams = Telnyx::Models::EmailInboxDeleteParams

  EmailInboxes = Telnyx::Models::EmailInboxes

  EmailInboxListParams = Telnyx::Models::EmailInboxListParams

  EmailInboxResponse = Telnyx::Models::EmailInboxResponse

  EmailInboxRetrieveParams = Telnyx::Models::EmailInboxRetrieveParams

  EmailMessageBatchParams = Telnyx::Models::EmailMessageBatchParams

  EmailMessageCreateParams = Telnyx::Models::EmailMessageCreateParams

  EmailMessageDeleteAllParams = Telnyx::Models::EmailMessageDeleteAllParams

  EmailMessageDeleteParams = Telnyx::Models::EmailMessageDeleteParams

  EmailMessageDeleteScheduleParams = Telnyx::Models::EmailMessageDeleteScheduleParams

  EmailMessageDetailResponse = Telnyx::Models::EmailMessageDetailResponse

  EmailMessageListParams = Telnyx::Models::EmailMessageListParams

  EmailMessageRetrieveEventsParams = Telnyx::Models::EmailMessageRetrieveEventsParams

  EmailMessageRetrieveParams = Telnyx::Models::EmailMessageRetrieveParams

  EmailMessages = Telnyx::Models::EmailMessages

  EmailMessageUpdateScheduleParams = Telnyx::Models::EmailMessageUpdateScheduleParams

  EmailTemplate = Telnyx::Models::EmailTemplate

  EmailTemplateCommon = Telnyx::Models::EmailTemplateCommon

  EmailTemplateCreateParams = Telnyx::Models::EmailTemplateCreateParams

  EmailTemplateDeleteParams = Telnyx::Models::EmailTemplateDeleteParams

  EmailTemplateListParams = Telnyx::Models::EmailTemplateListParams

  EmailTemplateRenderParams = Telnyx::Models::EmailTemplateRenderParams

  EmailTemplateReplaceParams = Telnyx::Models::EmailTemplateReplaceParams

  EmailTemplateResponse = Telnyx::Models::EmailTemplateResponse

  EmailTemplateRetrieveParams = Telnyx::Models::EmailTemplateRetrieveParams

  EmailTemplateUpdateParams = Telnyx::Models::EmailTemplateUpdateParams

  EmailThreadListParams = Telnyx::Models::EmailThreadListParams

  EmailThreadRetrieveParams = Telnyx::Models::EmailThreadRetrieveParams

  EmailUnsubscribeGroupCreateParams = Telnyx::Models::EmailUnsubscribeGroupCreateParams

  EmailUnsubscribeGroupDeleteParams = Telnyx::Models::EmailUnsubscribeGroupDeleteParams

  EmailUnsubscribeGroupListParams = Telnyx::Models::EmailUnsubscribeGroupListParams

  EmailUnsubscribeGroupRetrieveParams = Telnyx::Models::EmailUnsubscribeGroupRetrieveParams

  EmailUnsubscribeGroups = Telnyx::Models::EmailUnsubscribeGroups

  EmailUnsubscribeGroupUpdateParams = Telnyx::Models::EmailUnsubscribeGroupUpdateParams

  EmailValidationCheck = Telnyx::Models::EmailValidationCheck

  EmailValidationChecks = Telnyx::Models::EmailValidationChecks

  EmailValidationCreateParams = Telnyx::Models::EmailValidationCreateParams

  EmailValidations = Telnyx::Models::EmailValidations

  EmailWebhookRecipient = Telnyx::Models::EmailWebhookRecipient

  EncryptedMedia = Telnyx::Models::EncryptedMedia

  EnterpriseBrandedCallingParams = Telnyx::Models::EnterpriseBrandedCallingParams

  EnterpriseCreateParams = Telnyx::Models::EnterpriseCreateParams

  EnterpriseDeleteParams = Telnyx::Models::EnterpriseDeleteParams

  EnterpriseListParams = Telnyx::Models::EnterpriseListParams

  EnterprisePublic = Telnyx::Models::EnterprisePublic

  EnterprisePublicWrapped = Telnyx::Models::EnterprisePublicWrapped

  EnterpriseRetrieveParams = Telnyx::Models::EnterpriseRetrieveParams

  Enterprises = Telnyx::Models::Enterprises

  EnterpriseUpdateParams = Telnyx::Models::EnterpriseUpdateParams

  Envelope = Telnyx::Models::Envelope

  EventNode = Telnyx::Models::EventNode

  ExternalConnection = Telnyx::Models::ExternalConnection

  ExternalConnectionCreateParams = Telnyx::Models::ExternalConnectionCreateParams

  ExternalConnectionDeleteParams = Telnyx::Models::ExternalConnectionDeleteParams

  ExternalConnectionListParams = Telnyx::Models::ExternalConnectionListParams

  ExternalConnectionRetrieveParams = Telnyx::Models::ExternalConnectionRetrieveParams

  ExternalConnections = Telnyx::Models::ExternalConnections

  ExternalConnectionUpdateLocationParams = Telnyx::Models::ExternalConnectionUpdateLocationParams

  ExternalConnectionUpdateParams = Telnyx::Models::ExternalConnectionUpdateParams

  ExternalRequirements = Telnyx::Models::ExternalRequirements

  ExternalVoiceIntegrationsPaginationMeta = Telnyx::Models::ExternalVoiceIntegrationsPaginationMeta

  Fax = Telnyx::Models::Fax

  FaxApplication = Telnyx::Models::FaxApplication

  FaxApplicationCreateParams = Telnyx::Models::FaxApplicationCreateParams

  FaxApplicationDeleteParams = Telnyx::Models::FaxApplicationDeleteParams

  FaxApplicationListParams = Telnyx::Models::FaxApplicationListParams

  FaxApplicationRetrieveParams = Telnyx::Models::FaxApplicationRetrieveParams

  FaxApplicationUpdateParams = Telnyx::Models::FaxApplicationUpdateParams

  FaxCreateParams = Telnyx::Models::FaxCreateParams

  FaxDeleteParams = Telnyx::Models::FaxDeleteParams

  FaxDelivered = Telnyx::Models::FaxDelivered

  Faxes = Telnyx::Models::Faxes

  FaxFailed = Telnyx::Models::FaxFailed

  FaxListParams = Telnyx::Models::FaxListParams

  FaxMediaProcessed = Telnyx::Models::FaxMediaProcessed

  FaxQueued = Telnyx::Models::FaxQueued

  FaxRetrieveParams = Telnyx::Models::FaxRetrieveParams

  FaxSendingStarted = Telnyx::Models::FaxSendingStarted

  Feature = Telnyx::Models::Feature

  Fqdn = Telnyx::Models::Fqdn

  FqdnConnection = Telnyx::Models::FqdnConnection

  FqdnConnectionCreateParams = Telnyx::Models::FqdnConnectionCreateParams

  FqdnConnectionDeleteParams = Telnyx::Models::FqdnConnectionDeleteParams

  FqdnConnectionListParams = Telnyx::Models::FqdnConnectionListParams

  FqdnConnectionRetrieveParams = Telnyx::Models::FqdnConnectionRetrieveParams

  FqdnConnections = Telnyx::Models::FqdnConnections

  FqdnConnectionUpdateParams = Telnyx::Models::FqdnConnectionUpdateParams

  FqdnCreateParams = Telnyx::Models::FqdnCreateParams

  FqdnDeleteParams = Telnyx::Models::FqdnDeleteParams

  FqdnListParams = Telnyx::Models::FqdnListParams

  FqdnRetrieveParams = Telnyx::Models::FqdnRetrieveParams

  FqdnUpdateParams = Telnyx::Models::FqdnUpdateParams

  GcbChannelZone = Telnyx::Models::GcbChannelZone

  GcsConfigurationData = Telnyx::Models::GcsConfigurationData

  GenericPayConnectorConfig = Telnyx::Models::GenericPayConnectorConfig

  GlobalIP = Telnyx::Models::GlobalIP

  GlobalIPAllowedPortListParams = Telnyx::Models::GlobalIPAllowedPortListParams

  GlobalIPAssignment = Telnyx::Models::GlobalIPAssignment

  GlobalIPAssignmentCreateParams = Telnyx::Models::GlobalIPAssignmentCreateParams

  GlobalIPAssignmentDeleteParams = Telnyx::Models::GlobalIPAssignmentDeleteParams

  GlobalIPAssignmentListParams = Telnyx::Models::GlobalIPAssignmentListParams

  GlobalIPAssignmentRetrieveParams = Telnyx::Models::GlobalIPAssignmentRetrieveParams

  GlobalIPAssignmentsUsageRetrieveParams = Telnyx::Models::GlobalIPAssignmentsUsageRetrieveParams

  GlobalIPAssignmentUpdateParams = Telnyx::Models::GlobalIPAssignmentUpdateParams

  GlobalIPCreateParams = Telnyx::Models::GlobalIPCreateParams

  GlobalIPDeleteParams = Telnyx::Models::GlobalIPDeleteParams

  GlobalIPHealthCheck = Telnyx::Models::GlobalIPHealthCheck

  GlobalIPHealthCheckCreateParams = Telnyx::Models::GlobalIPHealthCheckCreateParams

  GlobalIPHealthCheckDeleteParams = Telnyx::Models::GlobalIPHealthCheckDeleteParams

  GlobalIPHealthCheckListParams = Telnyx::Models::GlobalIPHealthCheckListParams

  GlobalIPHealthCheckRetrieveParams = Telnyx::Models::GlobalIPHealthCheckRetrieveParams

  GlobalIPHealthCheckTypeListParams = Telnyx::Models::GlobalIPHealthCheckTypeListParams

  GlobalIPLatencyRetrieveParams = Telnyx::Models::GlobalIPLatencyRetrieveParams

  GlobalIPListParams = Telnyx::Models::GlobalIPListParams

  GlobalIPProtocolListParams = Telnyx::Models::GlobalIPProtocolListParams

  GlobalIPRetrieveParams = Telnyx::Models::GlobalIPRetrieveParams

  GroupListMeta = Telnyx::Models::GroupListMeta

  HostedNumber = Telnyx::Models::HostedNumber

  HostedNumberOrderEventWebhookEvent = Telnyx::Models::HostedNumberOrderEventWebhookEvent

  HTTP = Telnyx::Models::HTTP

  Iam = Telnyx::Models::Iam

  IamDecision = Telnyx::Models::IamDecision

  IamExplainParams = Telnyx::Models::IamExplainParams

  IamRetrieveAccessLogsParams = Telnyx::Models::IamRetrieveAccessLogsParams

  IamSimulateParams = Telnyx::Models::IamSimulateParams

  InboundChannelListParams = Telnyx::Models::InboundChannelListParams

  InboundChannelUpdateParams = Telnyx::Models::InboundChannelUpdateParams

  InboundFqdn = Telnyx::Models::InboundFqdn

  InboundIP = Telnyx::Models::InboundIP

  InboundMessage = Telnyx::Models::InboundMessage

  InboundMessageWebhookEvent = Telnyx::Models::InboundMessageWebhookEvent

  InboundSipHeader = Telnyx::Models::InboundSipHeader

  InexplicitNumberOrderCreateParams = Telnyx::Models::InexplicitNumberOrderCreateParams

  InexplicitNumberOrderListParams = Telnyx::Models::InexplicitNumberOrderListParams

  InexplicitNumberOrderResponse = Telnyx::Models::InexplicitNumberOrderResponse

  InexplicitNumberOrderRetrieveParams = Telnyx::Models::InexplicitNumberOrderRetrieveParams

  InfringementClaim = Telnyx::Models::InfringementClaim

  InfringementClaimContestParams = Telnyx::Models::InfringementClaimContestParams

  InfringementClaimRetrieveParams = Telnyx::Models::InfringementClaimRetrieveParams

  InfringementClaimWrapped = Telnyx::Models::InfringementClaimWrapped

  IntegrationSecret = Telnyx::Models::IntegrationSecret

  IntegrationSecretCreateParams = Telnyx::Models::IntegrationSecretCreateParams

  IntegrationSecretDeleteParams = Telnyx::Models::IntegrationSecretDeleteParams

  IntegrationSecretListParams = Telnyx::Models::IntegrationSecretListParams

  InterfaceStatus = Telnyx::Models::InterfaceStatus

  IntRange = Telnyx::Models::IntRange

  InventoryCoverageListParams = Telnyx::Models::InventoryCoverageListParams

  InvoiceListParams = Telnyx::Models::InvoiceListParams

  InvoiceRetrieveParams = Telnyx::Models::InvoiceRetrieveParams

  InworldVoiceSettings = Telnyx::Models::InworldVoiceSettings

  IP = Telnyx::Models::IP

  IPConnection = Telnyx::Models::IPConnection

  IPConnectionCreateParams = Telnyx::Models::IPConnectionCreateParams

  IPConnectionDeleteParams = Telnyx::Models::IPConnectionDeleteParams

  IPConnectionListParams = Telnyx::Models::IPConnectionListParams

  IPConnectionRetrieveParams = Telnyx::Models::IPConnectionRetrieveParams

  IPConnectionUpdateParams = Telnyx::Models::IPConnectionUpdateParams

  IPCreateParams = Telnyx::Models::IPCreateParams

  IPDeleteParams = Telnyx::Models::IPDeleteParams

  IPListParams = Telnyx::Models::IPListParams

  IPRetrieveParams = Telnyx::Models::IPRetrieveParams

  IPUpdateParams = Telnyx::Models::IPUpdateParams

  LedgerBillingGroupReport = Telnyx::Models::LedgerBillingGroupReport

  LedgerBillingGroupReportCreateParams = Telnyx::Models::LedgerBillingGroupReportCreateParams

  LedgerBillingGroupReportRetrieveParams = Telnyx::Models::LedgerBillingGroupReportRetrieveParams

  Legacy = Telnyx::Models::Legacy

  ListRetrieveAllParams = Telnyx::Models::ListRetrieveAllParams

  ListRetrieveByZoneParams = Telnyx::Models::ListRetrieveByZoneParams

  LlmTokenGateway = Telnyx::Models::LlmTokenGateway

  MachinePaymentAccountCreditParams = Telnyx::Models::MachinePaymentAccountCreditParams

  ManagedAccount = Telnyx::Models::ManagedAccount

  ManagedAccountBalance = Telnyx::Models::ManagedAccountBalance

  ManagedAccountCreateParams = Telnyx::Models::ManagedAccountCreateParams

  ManagedAccountGetAllocatableGlobalOutboundChannelsParams =
    Telnyx::Models::ManagedAccountGetAllocatableGlobalOutboundChannelsParams

  ManagedAccountListParams = Telnyx::Models::ManagedAccountListParams

  ManagedAccountRetrieveParams = Telnyx::Models::ManagedAccountRetrieveParams

  ManagedAccounts = Telnyx::Models::ManagedAccounts

  ManagedAccountUpdateGlobalChannelLimitParams =
    Telnyx::Models::ManagedAccountUpdateGlobalChannelLimitParams

  ManagedAccountUpdateParams = Telnyx::Models::ManagedAccountUpdateParams

  MediaDeleteParams = Telnyx::Models::MediaDeleteParams

  MediaDownloadParams = Telnyx::Models::MediaDownloadParams

  MediaListParams = Telnyx::Models::MediaListParams

  MediaResource = Telnyx::Models::MediaResource

  MediaRetrieveParams = Telnyx::Models::MediaRetrieveParams

  MediaUpdateParams = Telnyx::Models::MediaUpdateParams

  MediaUploadParams = Telnyx::Models::MediaUploadParams

  MeetingBot = Telnyx::Models::MeetingBot

  MeetingBotLoginGroup = Telnyx::Models::MeetingBotLoginGroup

  MeetingBotLoginGroupCreateParams = Telnyx::Models::MeetingBotLoginGroupCreateParams

  MeetingBotLoginGroupDeleteParams = Telnyx::Models::MeetingBotLoginGroupDeleteParams

  MeetingBotLoginGroupListParams = Telnyx::Models::MeetingBotLoginGroupListParams

  MeetingBotLoginGroupResponse = Telnyx::Models::MeetingBotLoginGroupResponse

  MeetingBotLoginGroupRetrieveParams = Telnyx::Models::MeetingBotLoginGroupRetrieveParams

  MeetingBotLoginGroups = Telnyx::Models::MeetingBotLoginGroups

  MeetingSession = Telnyx::Models::MeetingSession

  MeetingSessionAssistant = Telnyx::Models::MeetingSessionAssistant

  MeetingSessionCreateParams = Telnyx::Models::MeetingSessionCreateParams

  MeetingSessionDeleteParams = Telnyx::Models::MeetingSessionDeleteParams

  MeetingSessionDeleteRecordingMediaParams = Telnyx::Models::MeetingSessionDeleteRecordingMediaParams

  MeetingSessionDeleteTranscriptParams = Telnyx::Models::MeetingSessionDeleteTranscriptParams

  MeetingSessionLeavePolicy = Telnyx::Models::MeetingSessionLeavePolicy

  MeetingSessionListParams = Telnyx::Models::MeetingSessionListParams

  MeetingSessionRecordingDestination = Telnyx::Models::MeetingSessionRecordingDestination

  MeetingSessionRecordingExport = Telnyx::Models::MeetingSessionRecordingExport

  MeetingSessionResponse = Telnyx::Models::MeetingSessionResponse

  MeetingSessionRetrieveEventsParams = Telnyx::Models::MeetingSessionRetrieveEventsParams

  MeetingSessionRetrieveMeetingParams = Telnyx::Models::MeetingSessionRetrieveMeetingParams

  MeetingSessionRetrieveParams = Telnyx::Models::MeetingSessionRetrieveParams

  MeetingSessionRetrieveRecordingsParams = Telnyx::Models::MeetingSessionRetrieveRecordingsParams

  MeetingSessionRetrieveTranscriptParams = Telnyx::Models::MeetingSessionRetrieveTranscriptParams

  MeetingSessions = Telnyx::Models::MeetingSessions

  MeetingSessionUpdateParams = Telnyx::Models::MeetingSessionUpdateParams

  MessageCancelScheduledParams = Telnyx::Models::MessageCancelScheduledParams

  MessageEvent = Telnyx::Models::MessageEvent

  MessageRetrieveGroupMessagesParams = Telnyx::Models::MessageRetrieveGroupMessagesParams

  MessageRetrieveParams = Telnyx::Models::MessageRetrieveParams

  Messages = Telnyx::Models::Messages

  MessageSendGroupMmsParams = Telnyx::Models::MessageSendGroupMmsParams

  MessageSendLongCodeParams = Telnyx::Models::MessageSendLongCodeParams

  MessageSendNumberPoolParams = Telnyx::Models::MessageSendNumberPoolParams

  MessageSendParams = Telnyx::Models::MessageSendParams

  MessageSendShortCodeParams = Telnyx::Models::MessageSendShortCodeParams

  MessageSendWithAlphanumericSenderParams = Telnyx::Models::MessageSendWithAlphanumericSenderParams

  MessageTemplate = Telnyx::Models::MessageTemplate

  MessageWhatsappParams = Telnyx::Models::MessageWhatsappParams

  Messaging = Telnyx::Models::Messaging

  Messaging10dlc = Telnyx::Models::Messaging10dlc

  Messaging10dlcGetEnumParams = Telnyx::Models::Messaging10dlcGetEnumParams

  MessagingError = Telnyx::Models::MessagingError

  MessagingError0b38e7044b = Telnyx::Models::MessagingError0b38e7044b

  MessagingFeatureSet = Telnyx::Models::MessagingFeatureSet

  MessagingHostedNumberDeleteParams = Telnyx::Models::MessagingHostedNumberDeleteParams

  MessagingHostedNumberListParams = Telnyx::Models::MessagingHostedNumberListParams

  MessagingHostedNumberOrder = Telnyx::Models::MessagingHostedNumberOrder

  MessagingHostedNumberOrderCheckEligibilityParams =
    Telnyx::Models::MessagingHostedNumberOrderCheckEligibilityParams

  MessagingHostedNumberOrderCreateParams = Telnyx::Models::MessagingHostedNumberOrderCreateParams

  MessagingHostedNumberOrderCreateVerificationCodesParams =
    Telnyx::Models::MessagingHostedNumberOrderCreateVerificationCodesParams

  MessagingHostedNumberOrderDeleteParams = Telnyx::Models::MessagingHostedNumberOrderDeleteParams

  MessagingHostedNumberOrderListParams = Telnyx::Models::MessagingHostedNumberOrderListParams

  MessagingHostedNumberOrderRetrieveParams = Telnyx::Models::MessagingHostedNumberOrderRetrieveParams

  MessagingHostedNumberOrders = Telnyx::Models::MessagingHostedNumberOrders

  MessagingHostedNumberOrderValidateCodesParams =
    Telnyx::Models::MessagingHostedNumberOrderValidateCodesParams

  MessagingHostedNumberRetrieveParams = Telnyx::Models::MessagingHostedNumberRetrieveParams

  MessagingHostedNumberUpdateParams = Telnyx::Models::MessagingHostedNumberUpdateParams

  MessagingInboundMessage = Telnyx::Models::MessagingInboundMessage

  MessagingInboundMessagePayload = Telnyx::Models::MessagingInboundMessagePayload

  MessagingMetricsTimeFrame = Telnyx::Models::MessagingMetricsTimeFrame

  MessagingNumbersBulkUpdateCreateParams = Telnyx::Models::MessagingNumbersBulkUpdateCreateParams

  MessagingNumbersBulkUpdateRetrieveParams = Telnyx::Models::MessagingNumbersBulkUpdateRetrieveParams

  MessagingOptoutListParams = Telnyx::Models::MessagingOptoutListParams

  MessagingOutboundMessagePayload = Telnyx::Models::MessagingOutboundMessagePayload

  MessagingPaginationMeta = Telnyx::Models::MessagingPaginationMeta

  MessagingPaginationMeta0b38e7044b = Telnyx::Models::MessagingPaginationMeta0b38e7044b

  MessagingProfile = Telnyx::Models::MessagingProfile

  MessagingProfileCreateParams = Telnyx::Models::MessagingProfileCreateParams

  MessagingProfileDeleteParams = Telnyx::Models::MessagingProfileDeleteParams

  MessagingProfileFeatures = Telnyx::Models::MessagingProfileFeatures

  MessagingProfileListAlphanumericSenderIDsParams =
    Telnyx::Models::MessagingProfileListAlphanumericSenderIDsParams

  MessagingProfileListParams = Telnyx::Models::MessagingProfileListParams

  MessagingProfileListPhoneNumbersParams = Telnyx::Models::MessagingProfileListPhoneNumbersParams

  MessagingProfileListShortCodesParams = Telnyx::Models::MessagingProfileListShortCodesParams

  MessagingProfileMetricListParams = Telnyx::Models::MessagingProfileMetricListParams

  MessagingProfileRetrieveMetricsParams = Telnyx::Models::MessagingProfileRetrieveMetricsParams

  MessagingProfileRetrieveParams = Telnyx::Models::MessagingProfileRetrieveParams

  MessagingProfiles = Telnyx::Models::MessagingProfiles

  MessagingProfileUpdateParams = Telnyx::Models::MessagingProfileUpdateParams

  MessagingTollfree = Telnyx::Models::MessagingTollfree

  MessagingURLDomainListParams = Telnyx::Models::MessagingURLDomainListParams

  Metadata = Telnyx::Models::Metadata

  MinimaxVoiceSettings = Telnyx::Models::MinimaxVoiceSettings

  Mm7Metadata = Telnyx::Models::Mm7Metadata

  MobileNetworkOperatorListParams = Telnyx::Models::MobileNetworkOperatorListParams

  MobilePhoneNumber = Telnyx::Models::MobilePhoneNumber

  MobilePhoneNumberListParams = Telnyx::Models::MobilePhoneNumberListParams

  MobilePhoneNumberRetrieveParams = Telnyx::Models::MobilePhoneNumberRetrieveParams

  MobilePhoneNumbers = Telnyx::Models::MobilePhoneNumbers

  MobilePhoneNumberUpdateParams = Telnyx::Models::MobilePhoneNumberUpdateParams

  MobilePushCredentialCreateParams = Telnyx::Models::MobilePushCredentialCreateParams

  MobilePushCredentialDeleteParams = Telnyx::Models::MobilePushCredentialDeleteParams

  MobilePushCredentialListParams = Telnyx::Models::MobilePushCredentialListParams

  MobilePushCredentialRetrieveParams = Telnyx::Models::MobilePushCredentialRetrieveParams

  MobileVoiceConnection = Telnyx::Models::MobileVoiceConnection

  MobileVoiceConnectionCreateParams = Telnyx::Models::MobileVoiceConnectionCreateParams

  MobileVoiceConnectionDeleteParams = Telnyx::Models::MobileVoiceConnectionDeleteParams

  MobileVoiceConnectionListParams = Telnyx::Models::MobileVoiceConnectionListParams

  MobileVoiceConnectionRetrieveParams = Telnyx::Models::MobileVoiceConnectionRetrieveParams

  MobileVoiceConnectionUpdateParams = Telnyx::Models::MobileVoiceConnectionUpdateParams

  ModelMetadata = Telnyx::Models::ModelMetadata

  ModelsResponse = Telnyx::Models::ModelsResponse

  MonthDetail = Telnyx::Models::MonthDetail

  NetappsCursorPaginationMeta = Telnyx::Models::NetappsCursorPaginationMeta

  NetappsLocation = Telnyx::Models::NetappsLocation

  NetappsLocation17904fcfbc = Telnyx::Models::NetappsLocation17904fcfbc

  NetappsWireguardPeer = Telnyx::Models::NetappsWireguardPeer

  Network = Telnyx::Models::Network

  NetworkCoverageListParams = Telnyx::Models::NetworkCoverageListParams

  NetworkCreate = Telnyx::Models::NetworkCreate

  NetworkCreateParams = Telnyx::Models::NetworkCreateParams

  NetworkDeleteParams = Telnyx::Models::NetworkDeleteParams

  NetworkInterfaceRegion = Telnyx::Models::NetworkInterfaceRegion

  NetworkListInterfacesParams = Telnyx::Models::NetworkListInterfacesParams

  NetworkListParams = Telnyx::Models::NetworkListParams

  NetworkRetrieveParams = Telnyx::Models::NetworkRetrieveParams

  NetworkRoute = Telnyx::Models::NetworkRoute

  NetworkRouteCreateParams = Telnyx::Models::NetworkRouteCreateParams

  NetworkRouteDeleteParams = Telnyx::Models::NetworkRouteDeleteParams

  NetworkRouteListParams = Telnyx::Models::NetworkRouteListParams

  NetworkRouteRetrieveParams = Telnyx::Models::NetworkRouteRetrieveParams

  Networks = Telnyx::Models::Networks

  NetworkUpdateParams = Telnyx::Models::NetworkUpdateParams

  NoiseSuppressionEngineListParams = Telnyx::Models::NoiseSuppressionEngineListParams

  NotificationChannel = Telnyx::Models::NotificationChannel

  NotificationChannelCreateParams = Telnyx::Models::NotificationChannelCreateParams

  NotificationChannelDeleteParams = Telnyx::Models::NotificationChannelDeleteParams

  NotificationChannelListParams = Telnyx::Models::NotificationChannelListParams

  NotificationChannelRetrieveParams = Telnyx::Models::NotificationChannelRetrieveParams

  NotificationEventConditionListParams = Telnyx::Models::NotificationEventConditionListParams

  NotificationEventListParams = Telnyx::Models::NotificationEventListParams

  NotificationProfile = Telnyx::Models::NotificationProfile

  NotificationProfileCreateParams = Telnyx::Models::NotificationProfileCreateParams

  NotificationProfileDeleteParams = Telnyx::Models::NotificationProfileDeleteParams

  NotificationProfileListParams = Telnyx::Models::NotificationProfileListParams

  NotificationProfileRetrieveParams = Telnyx::Models::NotificationProfileRetrieveParams

  NotificationProfileUpdateParams = Telnyx::Models::NotificationProfileUpdateParams

  NotificationSetting = Telnyx::Models::NotificationSetting

  NotificationSettingCreateParams = Telnyx::Models::NotificationSettingCreateParams

  NotificationSettingDeleteParams = Telnyx::Models::NotificationSettingDeleteParams

  NotificationSettingListParams = Telnyx::Models::NotificationSettingListParams

  NotificationSettingRetrieveParams = Telnyx::Models::NotificationSettingRetrieveParams

  NumberBlockOrder = Telnyx::Models::NumberBlockOrder

  NumberBlockOrderCreateParams = Telnyx::Models::NumberBlockOrderCreateParams

  NumberBlockOrderListParams = Telnyx::Models::NumberBlockOrderListParams

  NumberBlockOrderRetrieveParams = Telnyx::Models::NumberBlockOrderRetrieveParams

  NumberHealthMetrics = Telnyx::Models::NumberHealthMetrics

  NumberLookupRetrieveParams = Telnyx::Models::NumberLookupRetrieveParams

  NumberOrderCreateParams = Telnyx::Models::NumberOrderCreateParams

  NumberOrderListParams = Telnyx::Models::NumberOrderListParams

  NumberOrderPhoneNumber = Telnyx::Models::NumberOrderPhoneNumber

  NumberOrderPhoneNumberListParams = Telnyx::Models::NumberOrderPhoneNumberListParams

  NumberOrderPhoneNumberRetrieveParams = Telnyx::Models::NumberOrderPhoneNumberRetrieveParams

  NumberOrderPhoneNumberUpdateRequirementGroupParams =
    Telnyx::Models::NumberOrderPhoneNumberUpdateRequirementGroupParams

  NumberOrderPhoneNumberUpdateRequirementsParams =
    Telnyx::Models::NumberOrderPhoneNumberUpdateRequirementsParams

  NumberOrderRetrieveParams = Telnyx::Models::NumberOrderRetrieveParams

  NumberOrderStatusUpdate = Telnyx::Models::NumberOrderStatusUpdate

  NumberOrderUpdateParams = Telnyx::Models::NumberOrderUpdateParams

  NumberOrderWithPhoneNumbers = Telnyx::Models::NumberOrderWithPhoneNumbers

  NumberPoolSettings = Telnyx::Models::NumberPoolSettings

  NumberReputationExternalVerificationStatusChangedWebhookEvent =
    Telnyx::Models::NumberReputationExternalVerificationStatusChangedWebhookEvent

  NumberReputationNumberFlaggedWebhookEvent = Telnyx::Models::NumberReputationNumberFlaggedWebhookEvent

  NumberReputationNumberRemovedWebhookEvent = Telnyx::Models::NumberReputationNumberRemovedWebhookEvent

  NumberReputationPaginationMeta = Telnyx::Models::NumberReputationPaginationMeta

  NumberReservation = Telnyx::Models::NumberReservation

  NumberReservationCreateParams = Telnyx::Models::NumberReservationCreateParams

  NumberReservationListParams = Telnyx::Models::NumberReservationListParams

  NumberReservationRetrieveParams = Telnyx::Models::NumberReservationRetrieveParams

  NumberReservations = Telnyx::Models::NumberReservations

  NumbersError73c9788e53 = Telnyx::Models::NumbersError73c9788e53

  NumbersFeatureCreateParams = Telnyx::Models::NumbersFeatureCreateParams

  NumbersPhoneNumberDetailed = Telnyx::Models::NumbersPhoneNumberDetailed

  OAuthClient = Telnyx::Models::OAuthClient

  OAuthClientCreateParams = Telnyx::Models::OAuthClientCreateParams

  OAuthClientDeleteParams = Telnyx::Models::OAuthClientDeleteParams

  OAuthClientListParams = Telnyx::Models::OAuthClientListParams

  OAuthClientRetrieveParams = Telnyx::Models::OAuthClientRetrieveParams

  OAuthClientUpdateParams = Telnyx::Models::OAuthClientUpdateParams

  OAuthGrant = Telnyx::Models::OAuthGrant

  OAuthGrantDeleteParams = Telnyx::Models::OAuthGrantDeleteParams

  OAuthGrantListParams = Telnyx::Models::OAuthGrantListParams

  OAuthGrantRetrieveParams = Telnyx::Models::OAuthGrantRetrieveParams

  OAuthGrantsParams = Telnyx::Models::OAuthGrantsParams

  OAuthIntrospectParams = Telnyx::Models::OAuthIntrospectParams

  OAuthRegisterParams = Telnyx::Models::OAuthRegisterParams

  OAuthRetrieveAuthorizeParams = Telnyx::Models::OAuthRetrieveAuthorizeParams

  OAuthRetrieveJwksParams = Telnyx::Models::OAuthRetrieveJwksParams

  OAuthRetrieveParams = Telnyx::Models::OAuthRetrieveParams

  OAuthTokenParams = Telnyx::Models::OAuthTokenParams

  OffsetMeta = Telnyx::Models::OffsetMeta

  OperatorConnect = Telnyx::Models::OperatorConnect

  OrganizationContact = Telnyx::Models::OrganizationContact

  Organizations = Telnyx::Models::Organizations

  OtaUpdateListParams = Telnyx::Models::OtaUpdateListParams

  OtaUpdateRetrieveParams = Telnyx::Models::OtaUpdateRetrieveParams

  OutboundCallRecording = Telnyx::Models::OutboundCallRecording

  OutboundFqdn = Telnyx::Models::OutboundFqdn

  OutboundIP = Telnyx::Models::OutboundIP

  OutboundMessage = Telnyx::Models::OutboundMessage

  OutboundMessagePayload = Telnyx::Models::OutboundMessagePayload

  OutboundVoiceProfile = Telnyx::Models::OutboundVoiceProfile

  OutboundVoiceProfileCreateParams = Telnyx::Models::OutboundVoiceProfileCreateParams

  OutboundVoiceProfileDeleteParams = Telnyx::Models::OutboundVoiceProfileDeleteParams

  OutboundVoiceProfileListParams = Telnyx::Models::OutboundVoiceProfileListParams

  OutboundVoiceProfileRetrieveParams = Telnyx::Models::OutboundVoiceProfileRetrieveParams

  OutboundVoiceProfileUpdateParams = Telnyx::Models::OutboundVoiceProfileUpdateParams

  PaginationMeta = Telnyx::Models::PaginationMeta

  PaginationMetaCloudflareIPListSync = Telnyx::Models::PaginationMetaCloudflareIPListSync

  PaginationMetaOAuth = Telnyx::Models::PaginationMetaOAuth

  PayConnector = Telnyx::Models::PayConnector

  PayConnectorCreateParams = Telnyx::Models::PayConnectorCreateParams

  PayConnectorDeleteParams = Telnyx::Models::PayConnectorDeleteParams

  PayConnectorListParams = Telnyx::Models::PayConnectorListParams

  PayConnectorResponse = Telnyx::Models::PayConnectorResponse

  PayConnectorRetrieveParams = Telnyx::Models::PayConnectorRetrieveParams

  PayConnectorUpdateParams = Telnyx::Models::PayConnectorUpdateParams

  Payment = Telnyx::Models::Payment

  PaymentCreateStoredPaymentTransactionParams = Telnyx::Models::PaymentCreateStoredPaymentTransactionParams

  PhoneNumber = Telnyx::Models::PhoneNumber

  PhoneNumberBlocks = Telnyx::Models::PhoneNumberBlocks

  PhoneNumberDeleteParams = Telnyx::Models::PhoneNumberDeleteParams

  PhoneNumberDetailed = Telnyx::Models::PhoneNumberDetailed

  PhoneNumberListParams = Telnyx::Models::PhoneNumberListParams

  PhoneNumberRetrieveParams = Telnyx::Models::PhoneNumberRetrieveParams

  PhoneNumbers = Telnyx::Models::PhoneNumbers

  PhoneNumbersJobPhoneNumber = Telnyx::Models::PhoneNumbersJobPhoneNumber

  PhoneNumberSlimListParams = Telnyx::Models::PhoneNumberSlimListParams

  PhoneNumbersRegulatoryRequirementRetrieveParams =
    Telnyx::Models::PhoneNumbersRegulatoryRequirementRetrieveParams

  PhoneNumberUpdateParams = Telnyx::Models::PhoneNumberUpdateParams

  PhoneNumberWithMessagingSettings = Telnyx::Models::PhoneNumberWithMessagingSettings

  PhysicalAddress = Telnyx::Models::PhysicalAddress

  PortabilityCheckRunParams = Telnyx::Models::PortabilityCheckRunParams

  Porting = Telnyx::Models::Porting

  PortingListUkCarriersParams = Telnyx::Models::PortingListUkCarriersParams

  PortingOrder = Telnyx::Models::PortingOrder

  PortingOrderActivationSettings = Telnyx::Models::PortingOrderActivationSettings

  PortingOrderActivationStatus = Telnyx::Models::PortingOrderActivationStatus

  PortingOrderCreateParams = Telnyx::Models::PortingOrderCreateParams

  PortingOrderDeleteParams = Telnyx::Models::PortingOrderDeleteParams

  PortingOrderDocuments = Telnyx::Models::PortingOrderDocuments

  PortingOrderEndUser = Telnyx::Models::PortingOrderEndUser

  PortingOrderEndUserAdmin = Telnyx::Models::PortingOrderEndUserAdmin

  PortingOrderEndUserLocation = Telnyx::Models::PortingOrderEndUserLocation

  PortingOrderListParams = Telnyx::Models::PortingOrderListParams

  PortingOrderMessaging = Telnyx::Models::PortingOrderMessaging

  PortingOrderMisc = Telnyx::Models::PortingOrderMisc

  PortingOrderPhoneNumberConfiguration = Telnyx::Models::PortingOrderPhoneNumberConfiguration

  PortingOrderRequirement = Telnyx::Models::PortingOrderRequirement

  PortingOrderRetrieveAllowedFocWindowsParams = Telnyx::Models::PortingOrderRetrieveAllowedFocWindowsParams

  PortingOrderRetrieveExceptionTypesParams = Telnyx::Models::PortingOrderRetrieveExceptionTypesParams

  PortingOrderRetrieveLoaTemplateParams = Telnyx::Models::PortingOrderRetrieveLoaTemplateParams

  PortingOrderRetrieveParams = Telnyx::Models::PortingOrderRetrieveParams

  PortingOrderRetrieveRequirementsParams = Telnyx::Models::PortingOrderRetrieveRequirementsParams

  PortingOrderRetrieveSubRequestParams = Telnyx::Models::PortingOrderRetrieveSubRequestParams

  PortingOrders = Telnyx::Models::PortingOrders

  PortingOrdersActivationJob = Telnyx::Models::PortingOrdersActivationJob

  PortingOrdersExceptionType = Telnyx::Models::PortingOrdersExceptionType

  PortingOrderStatus = Telnyx::Models::PortingOrderStatus

  PortingOrderType = Telnyx::Models::PortingOrderType

  PortingOrderUpdateParams = Telnyx::Models::PortingOrderUpdateParams

  PortingOrderUserFeedback = Telnyx::Models::PortingOrderUserFeedback

  PortingPhoneNumber = Telnyx::Models::PortingPhoneNumber

  PortingPhoneNumberListParams = Telnyx::Models::PortingPhoneNumberListParams

  PortoutDetails = Telnyx::Models::PortoutDetails

  PortoutListParams = Telnyx::Models::PortoutListParams

  PortoutListRejectionCodesParams = Telnyx::Models::PortoutListRejectionCodesParams

  PortoutRetrieveParams = Telnyx::Models::PortoutRetrieveParams

  Portouts = Telnyx::Models::Portouts

  PortoutUpdateStatusParams = Telnyx::Models::PortoutUpdateStatusParams

  Pricing = Telnyx::Models::Pricing

  PrivateWirelessGateway = Telnyx::Models::PrivateWirelessGateway

  PrivateWirelessGatewayCreateParams = Telnyx::Models::PrivateWirelessGatewayCreateParams

  PrivateWirelessGatewayDeleteParams = Telnyx::Models::PrivateWirelessGatewayDeleteParams

  PrivateWirelessGatewayListParams = Telnyx::Models::PrivateWirelessGatewayListParams

  PrivateWirelessGatewayRetrieveParams = Telnyx::Models::PrivateWirelessGatewayRetrieveParams

  PrivateWirelessGatewayStatus = Telnyx::Models::PrivateWirelessGatewayStatus

  PronunciationDictAliasItem = Telnyx::Models::PronunciationDictAliasItem

  PronunciationDictCreateParams = Telnyx::Models::PronunciationDictCreateParams

  PronunciationDictData = Telnyx::Models::PronunciationDictData

  PronunciationDictDeleteParams = Telnyx::Models::PronunciationDictDeleteParams

  PronunciationDictItem = Telnyx::Models::PronunciationDictItem

  PronunciationDictListParams = Telnyx::Models::PronunciationDictListParams

  PronunciationDictPhonemeItem = Telnyx::Models::PronunciationDictPhonemeItem

  PronunciationDictResponse = Telnyx::Models::PronunciationDictResponse

  PronunciationDictRetrieveParams = Telnyx::Models::PronunciationDictRetrieveParams

  PronunciationDictUpdateParams = Telnyx::Models::PronunciationDictUpdateParams

  PublicInternetGateway = Telnyx::Models::PublicInternetGateway

  PublicInternetGatewayCreateParams = Telnyx::Models::PublicInternetGatewayCreateParams

  PublicInternetGatewayDeleteParams = Telnyx::Models::PublicInternetGatewayDeleteParams

  PublicInternetGatewayListParams = Telnyx::Models::PublicInternetGatewayListParams

  PublicInternetGatewayRead = Telnyx::Models::PublicInternetGatewayRead

  PublicInternetGatewayRetrieveParams = Telnyx::Models::PublicInternetGatewayRetrieveParams

  PushCredential = Telnyx::Models::PushCredential

  PushCredentialResponse = Telnyx::Models::PushCredentialResponse

  PwgAssignedResourcesSummary = Telnyx::Models::PwgAssignedResourcesSummary

  Quality = Telnyx::Models::Quality

  Queue = Telnyx::Models::Queue

  QueueCreateParams = Telnyx::Models::QueueCreateParams

  QueueDeleteParams = Telnyx::Models::QueueDeleteParams

  QueueListParams = Telnyx::Models::QueueListParams

  QueueRetrieveParams = Telnyx::Models::QueueRetrieveParams

  Queues = Telnyx::Models::Queues

  QueueUpdateParams = Telnyx::Models::QueueUpdateParams

  Rcs = Telnyx::Models::Rcs

  RcsAgentMessage = Telnyx::Models::RcsAgentMessage

  RcsCardContent = Telnyx::Models::RcsCardContent

  RcsContentInfo = Telnyx::Models::RcsContentInfo

  RcsSuggestion = Telnyx::Models::RcsSuggestion

  RcsToItem = Telnyx::Models::RcsToItem

  Record = Telnyx::Models::Record

  RecordingDeletedWebhookEvent = Telnyx::Models::RecordingDeletedWebhookEvent

  RecordingDeleteParams = Telnyx::Models::RecordingDeleteParams

  RecordingDeletionFailedWebhookEvent = Telnyx::Models::RecordingDeletionFailedWebhookEvent

  RecordingExportedWebhookEvent = Telnyx::Models::RecordingExportedWebhookEvent

  RecordingExportFailedWebhookEvent = Telnyx::Models::RecordingExportFailedWebhookEvent

  RecordingListParams = Telnyx::Models::RecordingListParams

  RecordingResponse = Telnyx::Models::RecordingResponse

  RecordingResponseData = Telnyx::Models::RecordingResponseData

  RecordingRetrieveParams = Telnyx::Models::RecordingRetrieveParams

  Recordings = Telnyx::Models::Recordings

  RecordingTranscription = Telnyx::Models::RecordingTranscription

  RecordingTranscriptionDeleteParams = Telnyx::Models::RecordingTranscriptionDeleteParams

  RecordingTranscriptionListParams = Telnyx::Models::RecordingTranscriptionListParams

  RecordingTranscriptionRetrieveParams = Telnyx::Models::RecordingTranscriptionRetrieveParams

  RegionInformation = Telnyx::Models::RegionInformation

  RegionListParams = Telnyx::Models::RegionListParams

  RegionOut = Telnyx::Models::RegionOut

  RegulatoryRequirementRetrieveParams = Telnyx::Models::RegulatoryRequirementRetrieveParams

  ReplacedLinkClick = Telnyx::Models::ReplacedLinkClick

  ReplacedLinkClickWebhookEvent = Telnyx::Models::ReplacedLinkClickWebhookEvent

  Reports = Telnyx::Models::Reports

  Reputation = Telnyx::Models::Reputation

  ReputationData = Telnyx::Models::ReputationData

  RequirementGroup = Telnyx::Models::RequirementGroup

  RequirementGroupCreateParams = Telnyx::Models::RequirementGroupCreateParams

  RequirementGroupDeleteParams = Telnyx::Models::RequirementGroupDeleteParams

  RequirementGroupListParams = Telnyx::Models::RequirementGroupListParams

  RequirementGroupRetrieveParams = Telnyx::Models::RequirementGroupRetrieveParams

  RequirementGroupSubmitForApprovalParams = Telnyx::Models::RequirementGroupSubmitForApprovalParams

  RequirementGroupUpdateParams = Telnyx::Models::RequirementGroupUpdateParams

  RequirementListParams = Telnyx::Models::RequirementListParams

  RequirementRetrieveParams = Telnyx::Models::RequirementRetrieveParams

  RequirementTypeListParams = Telnyx::Models::RequirementTypeListParams

  RequirementTypeRetrieveParams = Telnyx::Models::RequirementTypeRetrieveParams

  ResembleVoiceSettings = Telnyx::Models::ResembleVoiceSettings

  ReservedPhoneNumber = Telnyx::Models::ReservedPhoneNumber

  Room = Telnyx::Models::Room

  RoomComposition = Telnyx::Models::RoomComposition

  RoomCompositionCreateParams = Telnyx::Models::RoomCompositionCreateParams

  RoomCompositionDeleteParams = Telnyx::Models::RoomCompositionDeleteParams

  RoomCompositionListParams = Telnyx::Models::RoomCompositionListParams

  RoomCompositionRetrieveParams = Telnyx::Models::RoomCompositionRetrieveParams

  RoomCreateParams = Telnyx::Models::RoomCreateParams

  RoomDeleteParams = Telnyx::Models::RoomDeleteParams

  RoomListParams = Telnyx::Models::RoomListParams

  RoomParticipant = Telnyx::Models::RoomParticipant

  RoomParticipantListParams = Telnyx::Models::RoomParticipantListParams

  RoomParticipantRetrieveParams = Telnyx::Models::RoomParticipantRetrieveParams

  RoomRecording = Telnyx::Models::RoomRecording

  RoomRecordingDeleteBulkParams = Telnyx::Models::RoomRecordingDeleteBulkParams

  RoomRecordingDeleteParams = Telnyx::Models::RoomRecordingDeleteParams

  RoomRecordingListParams = Telnyx::Models::RoomRecordingListParams

  RoomRecordingRetrieveParams = Telnyx::Models::RoomRecordingRetrieveParams

  RoomRetrieveParams = Telnyx::Models::RoomRetrieveParams

  Rooms = Telnyx::Models::Rooms

  RoomSession = Telnyx::Models::RoomSession

  RoomUpdateParams = Telnyx::Models::RoomUpdateParams

  S3ConfigurationData = Telnyx::Models::S3ConfigurationData

  S3GenericConfigurationData = Telnyx::Models::S3GenericConfigurationData

  SandboxesMeta = Telnyx::Models::SandboxesMeta

  ServicePlan = Telnyx::Models::ServicePlan

  Session = Telnyx::Models::Session

  SessionAnalysis = Telnyx::Models::SessionAnalysis

  SessionAnalysisRetrieveParams = Telnyx::Models::SessionAnalysisRetrieveParams

  SessionStatusChangedWebhookEvent = Telnyx::Models::SessionStatusChangedWebhookEvent

  SetiRetrieveBlackBoxTestResultsParams = Telnyx::Models::SetiRetrieveBlackBoxTestResultsParams

  Settings = Telnyx::Models::Settings

  ShortCode = Telnyx::Models::ShortCode

  ShortCodeListParams = Telnyx::Models::ShortCodeListParams

  ShortCodeRetrieveParams = Telnyx::Models::ShortCodeRetrieveParams

  ShortCodeUpdateParams = Telnyx::Models::ShortCodeUpdateParams

  SignaturePayload = Telnyx::Models::SignaturePayload

  SimCard = Telnyx::Models::SimCard

  SimCardActionsSummary = Telnyx::Models::SimCardActionsSummary

  SimCardDataUsageNotification = Telnyx::Models::SimCardDataUsageNotification

  SimCardDataUsageNotificationCreateParams = Telnyx::Models::SimCardDataUsageNotificationCreateParams

  SimCardDataUsageNotificationDeleteParams = Telnyx::Models::SimCardDataUsageNotificationDeleteParams

  SimCardDataUsageNotificationListParams = Telnyx::Models::SimCardDataUsageNotificationListParams

  SimCardDataUsageNotificationRetrieveParams = Telnyx::Models::SimCardDataUsageNotificationRetrieveParams

  SimCardDataUsageNotificationUpdateParams = Telnyx::Models::SimCardDataUsageNotificationUpdateParams

  SimCardDeleteParams = Telnyx::Models::SimCardDeleteParams

  SimCardGetActivationCodeParams = Telnyx::Models::SimCardGetActivationCodeParams

  SimCardGetDeviceDetailsParams = Telnyx::Models::SimCardGetDeviceDetailsParams

  SimCardGetPublicIPParams = Telnyx::Models::SimCardGetPublicIPParams

  SimCardGroup = Telnyx::Models::SimCardGroup

  SimCardGroupCreateParams = Telnyx::Models::SimCardGroupCreateParams

  SimCardGroupDeleteParams = Telnyx::Models::SimCardGroupDeleteParams

  SimCardGroupListParams = Telnyx::Models::SimCardGroupListParams

  SimCardGroupRetrieveParams = Telnyx::Models::SimCardGroupRetrieveParams

  SimCardGroups = Telnyx::Models::SimCardGroups

  SimCardGroupUpdateParams = Telnyx::Models::SimCardGroupUpdateParams

  SimCardListParams = Telnyx::Models::SimCardListParams

  SimCardListWirelessConnectivityLogsParams = Telnyx::Models::SimCardListWirelessConnectivityLogsParams

  SimCardOrder = Telnyx::Models::SimCardOrder

  SimCardOrderCreateParams = Telnyx::Models::SimCardOrderCreateParams

  SimCardOrderListParams = Telnyx::Models::SimCardOrderListParams

  SimCardOrderPreviewPreviewParams = Telnyx::Models::SimCardOrderPreviewPreviewParams

  SimCardOrderRetrieveParams = Telnyx::Models::SimCardOrderRetrieveParams

  SimCardRetrieveParams = Telnyx::Models::SimCardRetrieveParams

  SimCards = Telnyx::Models::SimCards

  SimCardStatus = Telnyx::Models::SimCardStatus

  SimCardUpdateParams = Telnyx::Models::SimCardUpdateParams

  SimpleSimCard = Telnyx::Models::SimpleSimCard

  SipHeader = Telnyx::Models::SipHeader

  SiprecConnectorCreateParams = Telnyx::Models::SiprecConnectorCreateParams

  SiprecConnectorDeleteParams = Telnyx::Models::SiprecConnectorDeleteParams

  SiprecConnectorResponse = Telnyx::Models::SiprecConnectorResponse

  SiprecConnectorRetrieveParams = Telnyx::Models::SiprecConnectorRetrieveParams

  SipRegistrationStatusListParams = Telnyx::Models::SipRegistrationStatusListParams

  SoundModifications = Telnyx::Models::SoundModifications

  SpeechToTextListProvidersParams = Telnyx::Models::SpeechToTextListProvidersParams

  SpeechToTextRetrieveTranscriptionParams = Telnyx::Models::SpeechToTextRetrieveTranscriptionParams

  SpendLimit = Telnyx::Models::SpendLimit

  SpendLimitBlock = Telnyx::Models::SpendLimitBlock

  SpendLimitCreateParams = Telnyx::Models::SpendLimitCreateParams

  SpendLimitDeleteParams = Telnyx::Models::SpendLimitDeleteParams

  SpendLimitListParams = Telnyx::Models::SpendLimitListParams

  SpendLimitPeriod = Telnyx::Models::SpendLimitPeriod

  SpendLimitResponse = Telnyx::Models::SpendLimitResponse

  SpendLimitUpdateParams = Telnyx::Models::SpendLimitUpdateParams

  Storage = Telnyx::Models::Storage

  StorageListMigrationSourceCoverageParams = Telnyx::Models::StorageListMigrationSourceCoverageParams

  StreamBidirectionalCodec = Telnyx::Models::StreamBidirectionalCodec

  StreamBidirectionalMode = Telnyx::Models::StreamBidirectionalMode

  StreamBidirectionalSamplingRate = Telnyx::Models::StreamBidirectionalSamplingRate

  StreamBidirectionalTargetLegs = Telnyx::Models::StreamBidirectionalTargetLegs

  StreamCodec = Telnyx::Models::StreamCodec

  SttIntegrationCreateParams = Telnyx::Models::SttIntegrationCreateParams

  SttIntegrationDeleteParams = Telnyx::Models::SttIntegrationDeleteParams

  SttIntegrationDisableParams = Telnyx::Models::SttIntegrationDisableParams

  SttIntegrationEnableParams = Telnyx::Models::SttIntegrationEnableParams

  SttIntegrationListParams = Telnyx::Models::SttIntegrationListParams

  SttIntegrationReplaceParams = Telnyx::Models::SttIntegrationReplaceParams

  SttIntegrationRetrieveDiscoverableParams = Telnyx::Models::SttIntegrationRetrieveDiscoverableParams

  SttIntegrationRetrieveParams = Telnyx::Models::SttIntegrationRetrieveParams

  SttIntegrationUpdateParams = Telnyx::Models::SttIntegrationUpdateParams

  SttServiceType = Telnyx::Models::SttServiceType

  SubNumberOrder = Telnyx::Models::SubNumberOrder

  SubNumberOrderCancelParams = Telnyx::Models::SubNumberOrderCancelParams

  SubNumberOrderListParams = Telnyx::Models::SubNumberOrderListParams

  SubNumberOrderPhoneNumber = Telnyx::Models::SubNumberOrderPhoneNumber

  SubNumberOrderRegulatoryRequirement = Telnyx::Models::SubNumberOrderRegulatoryRequirement

  SubNumberOrderRegulatoryRequirementWithValue =
    Telnyx::Models::SubNumberOrderRegulatoryRequirementWithValue

  SubNumberOrderRetrieveParams = Telnyx::Models::SubNumberOrderRetrieveParams

  SubNumberOrdersReportAPI = Telnyx::Models::SubNumberOrdersReportAPI

  SubNumberOrdersReportCreateParams = Telnyx::Models::SubNumberOrdersReportCreateParams

  SubNumberOrdersReportDownloadParams = Telnyx::Models::SubNumberOrdersReportDownloadParams

  SubNumberOrdersReportRetrieveParams = Telnyx::Models::SubNumberOrdersReportRetrieveParams

  SubNumberOrderUpdateParams = Telnyx::Models::SubNumberOrderUpdateParams

  SubNumberOrderUpdateRequirementGroupParams = Telnyx::Models::SubNumberOrderUpdateRequirementGroupParams

  SuccessResponse = Telnyx::Models::SuccessResponse

  SuppressedRecipient = Telnyx::Models::SuppressedRecipient

  TailscaleSubnetRouter = Telnyx::Models::TailscaleSubnetRouter

  TailscaleSubnetRouterCreateParams = Telnyx::Models::TailscaleSubnetRouterCreateParams

  TailscaleSubnetRouterDeleteParams = Telnyx::Models::TailscaleSubnetRouterDeleteParams

  TailscaleSubnetRouterListParams = Telnyx::Models::TailscaleSubnetRouterListParams

  TailscaleSubnetRouterRetrieveParams = Telnyx::Models::TailscaleSubnetRouterRetrieveParams

  TailscaleSubnetRouterUpdateParams = Telnyx::Models::TailscaleSubnetRouterUpdateParams

  TelephonyCredential = Telnyx::Models::TelephonyCredential

  TelephonyCredentialCreateParams = Telnyx::Models::TelephonyCredentialCreateParams

  TelephonyCredentialCreateTokenParams = Telnyx::Models::TelephonyCredentialCreateTokenParams

  TelephonyCredentialDeleteParams = Telnyx::Models::TelephonyCredentialDeleteParams

  TelephonyCredentialListParams = Telnyx::Models::TelephonyCredentialListParams

  TelephonyCredentialRetrieveParams = Telnyx::Models::TelephonyCredentialRetrieveParams

  TelephonyCredentialRetrieveTokenMaterialParams =
    Telnyx::Models::TelephonyCredentialRetrieveTokenMaterialParams

  TelephonyCredentialUpdateParams = Telnyx::Models::TelephonyCredentialUpdateParams

  TermsOfService = Telnyx::Models::TermsOfService

  TermsOfServiceRetrieveInfoParams = Telnyx::Models::TermsOfServiceRetrieveInfoParams

  TermsOfServiceRetrieveStatusParams = Telnyx::Models::TermsOfServiceRetrieveStatusParams

  Texml = Telnyx::Models::Texml

  TexmlApplication = Telnyx::Models::TexmlApplication

  TexmlApplicationCreateParams = Telnyx::Models::TexmlApplicationCreateParams

  TexmlApplicationDeleteParams = Telnyx::Models::TexmlApplicationDeleteParams

  TexmlApplicationListParams = Telnyx::Models::TexmlApplicationListParams

  TexmlApplicationRetrieveParams = Telnyx::Models::TexmlApplicationRetrieveParams

  TexmlApplicationUpdateParams = Telnyx::Models::TexmlApplicationUpdateParams

  TexmlInitiateAICallParams = Telnyx::Models::TexmlInitiateAICallParams

  TexmlSecretsParams = Telnyx::Models::TexmlSecretsParams

  TextToSpeechGenerateSpeechParams = Telnyx::Models::TextToSpeechGenerateSpeechParams

  TextToSpeechListVoicesParams = Telnyx::Models::TextToSpeechListVoicesParams

  TextToSpeechRetrieveSpeechParams = Telnyx::Models::TextToSpeechRetrieveSpeechParams

  TimeRange = Telnyx::Models::TimeRange

  TokenMaterial = Telnyx::Models::TokenMaterial

  TrackingSettings = Telnyx::Models::TrackingSettings

  TrafficPolicyProfile = Telnyx::Models::TrafficPolicyProfile

  TrafficPolicyProfileCreateParams = Telnyx::Models::TrafficPolicyProfileCreateParams

  TrafficPolicyProfileDeleteParams = Telnyx::Models::TrafficPolicyProfileDeleteParams

  TrafficPolicyProfileListParams = Telnyx::Models::TrafficPolicyProfileListParams

  TrafficPolicyProfileListServicesParams = Telnyx::Models::TrafficPolicyProfileListServicesParams

  TrafficPolicyProfileRetrieveParams = Telnyx::Models::TrafficPolicyProfileRetrieveParams

  TrafficPolicyProfileUpdateParams = Telnyx::Models::TrafficPolicyProfileUpdateParams

  TrafficType = Telnyx::Models::TrafficType

  TranscriptCompletedWebhookEvent = Telnyx::Models::TranscriptCompletedWebhookEvent

  TranscriptDeletedWebhookEvent = Telnyx::Models::TranscriptDeletedWebhookEvent

  Transcription = Telnyx::Models::Transcription

  TranscriptionWebhookEvent = Telnyx::Models::TranscriptionWebhookEvent

  TransportProtocol = Telnyx::Models::TransportProtocol

  Tunnel = Telnyx::Models::Tunnel

  TunnelCreateParams = Telnyx::Models::TunnelCreateParams

  TunnelDeleteParams = Telnyx::Models::TunnelDeleteParams

  TunnelListParams = Telnyx::Models::TunnelListParams

  TunnelRetrieveParams = Telnyx::Models::TunnelRetrieveParams

  Tunnels = Telnyx::Models::Tunnels

  TunnelWithToken = Telnyx::Models::TunnelWithToken

  UacConnection = Telnyx::Models::UacConnection

  UacConnectionCreateParams = Telnyx::Models::UacConnectionCreateParams

  UacConnectionDeleteParams = Telnyx::Models::UacConnectionDeleteParams

  UacConnectionListParams = Telnyx::Models::UacConnectionListParams

  UacConnectionRetrieveParams = Telnyx::Models::UacConnectionRetrieveParams

  UacConnections = Telnyx::Models::UacConnections

  UacConnectionUpdateParams = Telnyx::Models::UacConnectionUpdateParams

  UacExternalSettings = Telnyx::Models::UacExternalSettings

  UacInbound = Telnyx::Models::UacInbound

  UacInboundRequest = Telnyx::Models::UacInboundRequest

  UacInternalSettings = Telnyx::Models::UacInternalSettings

  UacOutbound = Telnyx::Models::UacOutbound

  UnsafeUnwrapWebhookEvent = Telnyx::Models::UnsafeUnwrapWebhookEvent

  UnsubscribeGroup = Telnyx::Models::UnsubscribeGroup

  UnsubscribeGroupResponse = Telnyx::Models::UnsubscribeGroupResponse

  UnwrapWebhookEvent = Telnyx::Models::UnwrapWebhookEvent

  UpdateCommunitySttEngineRequest = Telnyx::Models::UpdateCommunitySttEngineRequest

  UpdateEmailTemplateRequest = Telnyx::Models::UpdateEmailTemplateRequest

  UpdatePhoneNumberMessagingSettingsRequest = Telnyx::Models::UpdatePhoneNumberMessagingSettingsRequest

  UpdateRegulatoryRequirement = Telnyx::Models::UpdateRegulatoryRequirement

  URLShortenerSettings = Telnyx::Models::URLShortenerSettings

  UsagePaymentMethod = Telnyx::Models::UsagePaymentMethod

  UsageReportGetOptionsParams = Telnyx::Models::UsageReportGetOptionsParams

  UsageReportListParams = Telnyx::Models::UsageReportListParams

  UsageReportRetrieveSummaryParams = Telnyx::Models::UsageReportRetrieveSummaryParams

  UserAddress = Telnyx::Models::UserAddress

  UserAddressCreateParams = Telnyx::Models::UserAddressCreateParams

  UserAddressListParams = Telnyx::Models::UserAddressListParams

  UserAddressRetrieveParams = Telnyx::Models::UserAddressRetrieveParams

  UserProfileAPI = Telnyx::Models::UserProfileAPI

  UserProfileListParams = Telnyx::Models::UserProfileListParams

  UserProfilePatchAllParams = Telnyx::Models::UserProfilePatchAllParams

  UserRequirement = Telnyx::Models::UserRequirement

  UserTagListParams = Telnyx::Models::UserTagListParams

  VariableSchemaEntry = Telnyx::Models::VariableSchemaEntry

  Verification = Telnyx::Models::Verification

  VerificationRetrieveParams = Telnyx::Models::VerificationRetrieveParams

  Verifications = Telnyx::Models::Verifications

  VerificationTriggerCallParams = Telnyx::Models::VerificationTriggerCallParams

  VerificationTriggerFlashcallParams = Telnyx::Models::VerificationTriggerFlashcallParams

  VerificationTriggerSMSParams = Telnyx::Models::VerificationTriggerSMSParams

  VerificationTriggerWhatsappVerificationParams =
    Telnyx::Models::VerificationTriggerWhatsappVerificationParams

  VerifiedNumber = Telnyx::Models::VerifiedNumber

  VerifiedNumberCreateParams = Telnyx::Models::VerifiedNumberCreateParams

  VerifiedNumberDataWrapper = Telnyx::Models::VerifiedNumberDataWrapper

  VerifiedNumberDeleteParams = Telnyx::Models::VerifiedNumberDeleteParams

  VerifiedNumberListParams = Telnyx::Models::VerifiedNumberListParams

  VerifiedNumberRetrieveParams = Telnyx::Models::VerifiedNumberRetrieveParams

  VerifiedNumbers = Telnyx::Models::VerifiedNumbers

  VerifyProfile = Telnyx::Models::VerifyProfile

  VerifyProfileCreateParams = Telnyx::Models::VerifyProfileCreateParams

  VerifyProfileCreateTemplateParams = Telnyx::Models::VerifyProfileCreateTemplateParams

  VerifyProfileData = Telnyx::Models::VerifyProfileData

  VerifyProfileDeleteParams = Telnyx::Models::VerifyProfileDeleteParams

  VerifyProfileListParams = Telnyx::Models::VerifyProfileListParams

  VerifyProfileMessageTemplateResponse = Telnyx::Models::VerifyProfileMessageTemplateResponse

  VerifyProfileRetrieveParams = Telnyx::Models::VerifyProfileRetrieveParams

  VerifyProfileRetrieveTemplatesParams = Telnyx::Models::VerifyProfileRetrieveTemplatesParams

  VerifyProfileUpdateParams = Telnyx::Models::VerifyProfileUpdateParams

  VerifyProfileUpdateTemplateParams = Telnyx::Models::VerifyProfileUpdateTemplateParams

  VideoRegion = Telnyx::Models::VideoRegion

  VirtualCrossConnectCombined = Telnyx::Models::VirtualCrossConnectCombined

  VirtualCrossConnectCreate = Telnyx::Models::VirtualCrossConnectCreate

  VirtualCrossConnectCreateParams = Telnyx::Models::VirtualCrossConnectCreateParams

  VirtualCrossConnectDeleteParams = Telnyx::Models::VirtualCrossConnectDeleteParams

  VirtualCrossConnectListParams = Telnyx::Models::VirtualCrossConnectListParams

  VirtualCrossConnectPatch = Telnyx::Models::VirtualCrossConnectPatch

  VirtualCrossConnectRetrieveParams = Telnyx::Models::VirtualCrossConnectRetrieveParams

  VirtualCrossConnectsCoverageListParams = Telnyx::Models::VirtualCrossConnectsCoverageListParams

  VirtualCrossConnectUpdateParams = Telnyx::Models::VirtualCrossConnectUpdateParams

  VoiceCloneCreateFromUploadParams = Telnyx::Models::VoiceCloneCreateFromUploadParams

  VoiceCloneCreateParams = Telnyx::Models::VoiceCloneCreateParams

  VoiceCloneData = Telnyx::Models::VoiceCloneData

  VoiceCloneDeleteParams = Telnyx::Models::VoiceCloneDeleteParams

  VoiceCloneDownloadSampleParams = Telnyx::Models::VoiceCloneDownloadSampleParams

  VoiceCloneFromSampleParams = Telnyx::Models::VoiceCloneFromSampleParams

  VoiceCloneListParams = Telnyx::Models::VoiceCloneListParams

  VoiceCloneResponse = Telnyx::Models::VoiceCloneResponse

  VoiceCloneUpdateParams = Telnyx::Models::VoiceCloneUpdateParams

  VoiceDesignCreateParams = Telnyx::Models::VoiceDesignCreateParams

  VoiceDesignData = Telnyx::Models::VoiceDesignData

  VoiceDesignDeleteParams = Telnyx::Models::VoiceDesignDeleteParams

  VoiceDesignDeleteVersionParams = Telnyx::Models::VoiceDesignDeleteVersionParams

  VoiceDesignDownloadSampleParams = Telnyx::Models::VoiceDesignDownloadSampleParams

  VoiceDesignListParams = Telnyx::Models::VoiceDesignListParams

  VoiceDesignRenameParams = Telnyx::Models::VoiceDesignRenameParams

  VoiceDesignResponse = Telnyx::Models::VoiceDesignResponse

  VoiceDesignRetrieveParams = Telnyx::Models::VoiceDesignRetrieveParams

  VoiceDesignsPaginationMeta = Telnyx::Models::VoiceDesignsPaginationMeta

  VoiceDesignSummaryData = Telnyx::Models::VoiceDesignSummaryData

  VoiceSampleCreateParams = Telnyx::Models::VoiceSampleCreateParams

  VoiceSampleData = Telnyx::Models::VoiceSampleData

  VoiceSampleDeleteParams = Telnyx::Models::VoiceSampleDeleteParams

  VoiceSampleFromCloneParams = Telnyx::Models::VoiceSampleFromCloneParams

  VoiceSampleListParams = Telnyx::Models::VoiceSampleListParams

  VoiceSampleResponse = Telnyx::Models::VoiceSampleResponse

  VoiceSampleRetrieveAudioParams = Telnyx::Models::VoiceSampleRetrieveAudioParams

  VoiceSampleRetrieveParams = Telnyx::Models::VoiceSampleRetrieveParams

  VoiceSampleRetrieveReferenceParams = Telnyx::Models::VoiceSampleRetrieveReferenceParams

  VoiceSDKCallReport = Telnyx::Models::VoiceSDKCallReport

  VoiceSDKCallReportListParams = Telnyx::Models::VoiceSDKCallReportListParams

  VoiceSDKCallReportLogEntry = Telnyx::Models::VoiceSDKCallReportLogEntry

  VoiceSDKCallReportRetrieveParams = Telnyx::Models::VoiceSDKCallReportRetrieveParams

  WebhookAPIVersion = Telnyx::Models::WebhookAPIVersion

  WebhookDelivery = Telnyx::Models::WebhookDelivery

  WebhookDeliveryListParams = Telnyx::Models::WebhookDeliveryListParams

  WebhookDeliveryRetrieveParams = Telnyx::Models::WebhookDeliveryRetrieveParams

  WebhookUnsafeUnwrapParams = Telnyx::Models::WebhookUnsafeUnwrapParams

  WebhookUnwrapParams = Telnyx::Models::WebhookUnwrapParams

  WebSearch = Telnyx::Models::WebSearch

  WebSearchContentsParams = Telnyx::Models::WebSearchContentsParams

  WebSearchCreateParams = Telnyx::Models::WebSearchCreateParams

  WebSearchResult = Telnyx::Models::WebSearchResult

  WellKnownRetrieveAuthorizationServerMetadataParams =
    Telnyx::Models::WellKnownRetrieveAuthorizationServerMetadataParams

  WellKnownRetrieveProtectedResourceMetadataParams =
    Telnyx::Models::WellKnownRetrieveProtectedResourceMetadataParams

  Whatsapp = Telnyx::Models::Whatsapp

  WhatsappAccountUpdate = Telnyx::Models::WhatsappAccountUpdate

  WhatsappContact = Telnyx::Models::WhatsappContact

  WhatsappInteractive = Telnyx::Models::WhatsappInteractive

  WhatsappLocation = Telnyx::Models::WhatsappLocation

  WhatsappMedia = Telnyx::Models::WhatsappMedia

  WhatsappMessageContent = Telnyx::Models::WhatsappMessageContent

  WhatsappMessageEcho = Telnyx::Models::WhatsappMessageEcho

  WhatsappMessageTemplateDeleteParams = Telnyx::Models::WhatsappMessageTemplateDeleteParams

  WhatsappMessageTemplateRetrieveParams = Telnyx::Models::WhatsappMessageTemplateRetrieveParams

  WhatsappMessageTemplateUpdateParams = Telnyx::Models::WhatsappMessageTemplateUpdateParams

  WhatsappReaction = Telnyx::Models::WhatsappReaction

  WhatsappTemplateData = Telnyx::Models::WhatsappTemplateData

  WhatsappWabaAddedWebhookEvent = Telnyx::Models::WhatsappWabaAddedWebhookEvent

  WireguardInterface = Telnyx::Models::WireguardInterface

  WireguardInterfaceCreateParams = Telnyx::Models::WireguardInterfaceCreateParams

  WireguardInterfaceDeleteParams = Telnyx::Models::WireguardInterfaceDeleteParams

  WireguardInterfaceListParams = Telnyx::Models::WireguardInterfaceListParams

  WireguardInterfaceRead = Telnyx::Models::WireguardInterfaceRead

  WireguardInterfaceRetrieveParams = Telnyx::Models::WireguardInterfaceRetrieveParams

  WireguardPeer = Telnyx::Models::WireguardPeer

  WireguardPeerCreateParams = Telnyx::Models::WireguardPeerCreateParams

  WireguardPeerDeleteParams = Telnyx::Models::WireguardPeerDeleteParams

  WireguardPeerListParams = Telnyx::Models::WireguardPeerListParams

  WireguardPeerPatch = Telnyx::Models::WireguardPeerPatch

  WireguardPeerRetrieveConfigParams = Telnyx::Models::WireguardPeerRetrieveConfigParams

  WireguardPeerRetrieveParams = Telnyx::Models::WireguardPeerRetrieveParams

  WireguardPeerUpdateParams = Telnyx::Models::WireguardPeerUpdateParams

  Wireless = Telnyx::Models::Wireless

  WirelessBlocklist = Telnyx::Models::WirelessBlocklist

  WirelessBlocklistCreateParams = Telnyx::Models::WirelessBlocklistCreateParams

  WirelessBlocklistDeleteParams = Telnyx::Models::WirelessBlocklistDeleteParams

  WirelessBlocklistListParams = Telnyx::Models::WirelessBlocklistListParams

  WirelessBlocklistRetrieveParams = Telnyx::Models::WirelessBlocklistRetrieveParams

  WirelessBlocklistUpdateParams = Telnyx::Models::WirelessBlocklistUpdateParams

  WirelessBlocklistValueListParams = Telnyx::Models::WirelessBlocklistValueListParams

  WirelessError = Telnyx::Models::WirelessError

  WirelessPrivateWirelessGateway = Telnyx::Models::WirelessPrivateWirelessGateway

  WirelessRetrieveRegionsParams = Telnyx::Models::WirelessRetrieveRegionsParams

  X402 = Telnyx::Models::X402

  XaiVoiceSettings = Telnyx::Models::XaiVoiceSettings
end
