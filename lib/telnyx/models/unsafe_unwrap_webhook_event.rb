# frozen_string_literal: true

module Telnyx
  module Models
    module UnsafeUnwrapWebhookEvent
      extend Telnyx::Internal::Type::Union

      variant -> { Telnyx::CallAIGatherEndedWebhookEvent }

      variant -> { Telnyx::CallAIGatherMessageHistoryUpdatedWebhookEvent }

      variant -> { Telnyx::CallAIGatherPartialResultsWebhookEvent }

      variant -> { Telnyx::ArtifactCompletedWebhookEvent }

      variant -> { Telnyx::ArtifactFailedWebhookEvent }

      variant -> { Telnyx::CallAnalyzedWebhookEvent }

      variant -> { Telnyx::CallAnsweredWebhookEvent }

      variant -> { Telnyx::CallBridgedWebhookEvent }

      variant -> { Telnyx::CallConversationCreatedWebhookEvent }

      variant -> { Telnyx::CallConversationEndedWebhookEvent }

      variant -> { Telnyx::CallConversationInsightsGeneratedWebhookEvent }

      variant -> { Telnyx::CallConversationMessagesAddedWebhookEvent }

      variant -> { Telnyx::CallConversationStartFailedWebhookEvent }

      variant -> { Telnyx::CallCostWebhookEvent }

      variant -> { Telnyx::CallDeepfakeDetectionErrorWebhookEvent }

      variant -> { Telnyx::CallDeepfakeDetectionResultWebhookEvent }

      variant -> { Telnyx::CallDtmfReceivedWebhookEvent }

      variant -> { Telnyx::CallEnqueuedWebhookEvent }

      variant -> { Telnyx::CallForkStartedWebhookEvent }

      variant -> { Telnyx::CallForkStoppedWebhookEvent }

      variant -> { Telnyx::CallGatherEndedWebhookEvent }

      variant -> { Telnyx::CallHangupWebhookEvent }

      variant -> { Telnyx::CallHoldWebhookEvent }

      variant -> { Telnyx::CallInitiatedWebhookEvent }

      variant -> { Telnyx::CallLeftQueueWebhookEvent }

      variant -> { Telnyx::CallMachineDetectionEndedWebhookEvent }

      variant -> { Telnyx::CallMachineGreetingEndedWebhookEvent }

      variant -> { Telnyx::CallMachinePremiumCallScreeningDetectedWebhookEvent }

      variant -> { Telnyx::CallMachinePremiumDetectionEndedWebhookEvent }

      variant -> { Telnyx::CallMachinePremiumDetectionStartedWebhookEvent }

      variant -> { Telnyx::CallMachinePremiumGreetingEndedWebhookEvent }

      variant -> { Telnyx::CallPaymentCompletedWebhookEvent }

      variant -> { Telnyx::CallPaymentProgressWebhookEvent }

      variant -> { Telnyx::CallPlaybackEndedWebhookEvent }

      variant -> { Telnyx::CallPlaybackStartedWebhookEvent }

      variant -> { Telnyx::CallRecordingErrorWebhookEvent }

      variant -> { Telnyx::CallRecordingSavedWebhookEvent }

      variant -> { Telnyx::CallRecordingTranscriptionSavedWebhookEvent }

      variant -> { Telnyx::CallReferCompletedWebhookEvent }

      variant -> { Telnyx::CallReferFailedWebhookEvent }

      variant -> { Telnyx::CallReferStartedWebhookEvent }

      variant -> { Telnyx::CallSiprecFailedWebhookEvent }

      variant -> { Telnyx::CallSiprecStartedWebhookEvent }

      variant -> { Telnyx::CallSiprecStoppedWebhookEvent }

      variant -> { Telnyx::CallSpeakEndedWebhookEvent }

      variant -> { Telnyx::CallSpeakStartedWebhookEvent }

      variant -> { Telnyx::CallStreamingFailedWebhookEvent }

      variant -> { Telnyx::CallStreamingStartedWebhookEvent }

      variant -> { Telnyx::CallStreamingStoppedWebhookEvent }

      variant -> { Telnyx::CallUnholdWebhookEvent }

      variant -> { Telnyx::CampaignStatusUpdate }

      variant -> { Telnyx::ConferenceCreatedWebhookEvent }

      variant -> { Telnyx::ConferenceEndedWebhookEvent }

      variant -> { Telnyx::ConferenceFloorChanged }

      variant -> { Telnyx::ConferenceParticipantJoinedWebhookEvent }

      variant -> { Telnyx::ConferenceParticipantLeftWebhookEvent }

      variant -> { Telnyx::ConferenceParticipantPlaybackEndedWebhookEvent }

      variant -> { Telnyx::ConferenceParticipantPlaybackStartedWebhookEvent }

      variant -> { Telnyx::ConferenceParticipantSpeakEndedWebhookEvent }

      variant -> { Telnyx::ConferenceParticipantSpeakStartedWebhookEvent }

      variant -> { Telnyx::ConferencePlaybackEndedWebhookEvent }

      variant -> { Telnyx::ConferencePlaybackStartedWebhookEvent }

      variant -> { Telnyx::ConferenceRecordingSavedWebhookEvent }

      variant -> { Telnyx::ConferenceSpeakEndedWebhookEvent }

      variant -> { Telnyx::ConferenceSpeakStartedWebhookEvent }

      variant -> { Telnyx::DeliveryUpdateWebhookEvent }

      variant -> { Telnyx::FaxDelivered }

      variant -> { Telnyx::FaxFailed }

      variant -> { Telnyx::FaxMediaProcessed }

      variant -> { Telnyx::FaxQueued }

      variant -> { Telnyx::FaxSendingStarted }

      variant -> { Telnyx::HostedNumberOrderEventWebhookEvent }

      variant -> { Telnyx::InboundMessageWebhookEvent }

      variant -> { Telnyx::NumberOrderStatusUpdate }

      variant -> { Telnyx::NumberReputationExternalVerificationStatusChangedWebhookEvent }

      variant -> { Telnyx::NumberReputationNumberFlaggedWebhookEvent }

      variant -> { Telnyx::NumberReputationNumberRemovedWebhookEvent }

      variant -> { Telnyx::RecordingDeletedWebhookEvent }

      variant -> { Telnyx::RecordingDeletionFailedWebhookEvent }

      variant -> { Telnyx::RecordingExportFailedWebhookEvent }

      variant -> { Telnyx::RecordingExportedWebhookEvent }

      variant -> { Telnyx::ReplacedLinkClickWebhookEvent }

      variant -> { Telnyx::SessionStatusChangedWebhookEvent }

      variant -> { Telnyx::TranscriptCompletedWebhookEvent }

      variant -> { Telnyx::TranscriptDeletedWebhookEvent }

      variant -> { Telnyx::TranscriptionWebhookEvent }

      variant -> { Telnyx::WhatsappAccountUpdate }

      variant -> { Telnyx::WhatsappMessageEcho }

      variant -> { Telnyx::WhatsappWabaAddedWebhookEvent }

      # @!method self.variants
      #   @return [Array(Telnyx::Models::CallAIGatherEndedWebhookEvent, Telnyx::Models::CallAIGatherMessageHistoryUpdatedWebhookEvent, Telnyx::Models::CallAIGatherPartialResultsWebhookEvent, Telnyx::Models::ArtifactCompletedWebhookEvent, Telnyx::Models::ArtifactFailedWebhookEvent, Telnyx::Models::CallAnalyzedWebhookEvent, Telnyx::Models::CallAnsweredWebhookEvent, Telnyx::Models::CallBridgedWebhookEvent, Telnyx::Models::CallConversationCreatedWebhookEvent, Telnyx::Models::CallConversationEndedWebhookEvent, Telnyx::Models::CallConversationInsightsGeneratedWebhookEvent, Telnyx::Models::CallConversationMessagesAddedWebhookEvent, Telnyx::Models::CallConversationStartFailedWebhookEvent, Telnyx::Models::CallCostWebhookEvent, Telnyx::Models::CallDeepfakeDetectionErrorWebhookEvent, Telnyx::Models::CallDeepfakeDetectionResultWebhookEvent, Telnyx::Models::CallDtmfReceivedWebhookEvent, Telnyx::Models::CallEnqueuedWebhookEvent, Telnyx::Models::CallForkStartedWebhookEvent, Telnyx::Models::CallForkStoppedWebhookEvent, Telnyx::Models::CallGatherEndedWebhookEvent, Telnyx::Models::CallHangupWebhookEvent, Telnyx::Models::CallHoldWebhookEvent, Telnyx::Models::CallInitiatedWebhookEvent, Telnyx::Models::CallLeftQueueWebhookEvent, Telnyx::Models::CallMachineDetectionEndedWebhookEvent, Telnyx::Models::CallMachineGreetingEndedWebhookEvent, Telnyx::Models::CallMachinePremiumCallScreeningDetectedWebhookEvent, Telnyx::Models::CallMachinePremiumDetectionEndedWebhookEvent, Telnyx::Models::CallMachinePremiumDetectionStartedWebhookEvent, Telnyx::Models::CallMachinePremiumGreetingEndedWebhookEvent, Telnyx::Models::CallPaymentCompletedWebhookEvent, Telnyx::Models::CallPaymentProgressWebhookEvent, Telnyx::Models::CallPlaybackEndedWebhookEvent, Telnyx::Models::CallPlaybackStartedWebhookEvent, Telnyx::Models::CallRecordingErrorWebhookEvent, Telnyx::Models::CallRecordingSavedWebhookEvent, Telnyx::Models::CallRecordingTranscriptionSavedWebhookEvent, Telnyx::Models::CallReferCompletedWebhookEvent, Telnyx::Models::CallReferFailedWebhookEvent, Telnyx::Models::CallReferStartedWebhookEvent, Telnyx::Models::CallSiprecFailedWebhookEvent, Telnyx::Models::CallSiprecStartedWebhookEvent, Telnyx::Models::CallSiprecStoppedWebhookEvent, Telnyx::Models::CallSpeakEndedWebhookEvent, Telnyx::Models::CallSpeakStartedWebhookEvent, Telnyx::Models::CallStreamingFailedWebhookEvent, Telnyx::Models::CallStreamingStartedWebhookEvent, Telnyx::Models::CallStreamingStoppedWebhookEvent, Telnyx::Models::CallUnholdWebhookEvent, Telnyx::Models::CampaignStatusUpdate, Telnyx::Models::ConferenceCreatedWebhookEvent, Telnyx::Models::ConferenceEndedWebhookEvent, Telnyx::Models::ConferenceFloorChanged, Telnyx::Models::ConferenceParticipantJoinedWebhookEvent, Telnyx::Models::ConferenceParticipantLeftWebhookEvent, Telnyx::Models::ConferenceParticipantPlaybackEndedWebhookEvent, Telnyx::Models::ConferenceParticipantPlaybackStartedWebhookEvent, Telnyx::Models::ConferenceParticipantSpeakEndedWebhookEvent, Telnyx::Models::ConferenceParticipantSpeakStartedWebhookEvent, Telnyx::Models::ConferencePlaybackEndedWebhookEvent, Telnyx::Models::ConferencePlaybackStartedWebhookEvent, Telnyx::Models::ConferenceRecordingSavedWebhookEvent, Telnyx::Models::ConferenceSpeakEndedWebhookEvent, Telnyx::Models::ConferenceSpeakStartedWebhookEvent, Telnyx::Models::DeliveryUpdateWebhookEvent, Telnyx::Models::FaxDelivered, Telnyx::Models::FaxFailed, Telnyx::Models::FaxMediaProcessed, Telnyx::Models::FaxQueued, Telnyx::Models::FaxSendingStarted, Telnyx::Models::HostedNumberOrderEventWebhookEvent, Telnyx::Models::InboundMessageWebhookEvent, Telnyx::Models::NumberOrderStatusUpdate, Telnyx::Models::NumberReputationExternalVerificationStatusChangedWebhookEvent, Telnyx::Models::NumberReputationNumberFlaggedWebhookEvent, Telnyx::Models::NumberReputationNumberRemovedWebhookEvent, Telnyx::Models::RecordingDeletedWebhookEvent, Telnyx::Models::RecordingDeletionFailedWebhookEvent, Telnyx::Models::RecordingExportFailedWebhookEvent, Telnyx::Models::RecordingExportedWebhookEvent, Telnyx::Models::ReplacedLinkClickWebhookEvent, Telnyx::Models::SessionStatusChangedWebhookEvent, Telnyx::Models::TranscriptCompletedWebhookEvent, Telnyx::Models::TranscriptDeletedWebhookEvent, Telnyx::Models::TranscriptionWebhookEvent, Telnyx::Models::WhatsappAccountUpdate, Telnyx::Models::WhatsappMessageEcho, Telnyx::Models::WhatsappWabaAddedWebhookEvent)]
    end
  end
end
