# typed: strong

module Telnyx
  module Models
    module UnsafeUnwrapWebhookEvent
      extend Telnyx::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Telnyx::CallAIGatherEndedWebhookEvent,
            Telnyx::CallAIGatherMessageHistoryUpdatedWebhookEvent,
            Telnyx::CallAIGatherPartialResultsWebhookEvent,
            Telnyx::ArtifactCompletedWebhookEvent,
            Telnyx::ArtifactFailedWebhookEvent,
            Telnyx::CallAnalyzedWebhookEvent,
            Telnyx::CallAnsweredWebhookEvent,
            Telnyx::CallBridgedWebhookEvent,
            Telnyx::CallConversationCreatedWebhookEvent,
            Telnyx::CallConversationEndedWebhookEvent,
            Telnyx::CallConversationInsightsGeneratedWebhookEvent,
            Telnyx::CallConversationMessagesAddedWebhookEvent,
            Telnyx::CallConversationStartFailedWebhookEvent,
            Telnyx::CallCostWebhookEvent,
            Telnyx::CallDeepfakeDetectionErrorWebhookEvent,
            Telnyx::CallDeepfakeDetectionResultWebhookEvent,
            Telnyx::CallDtmfReceivedWebhookEvent,
            Telnyx::CallEnqueuedWebhookEvent,
            Telnyx::CallForkStartedWebhookEvent,
            Telnyx::CallForkStoppedWebhookEvent,
            Telnyx::CallGatherEndedWebhookEvent,
            Telnyx::CallHangupWebhookEvent,
            Telnyx::CallHoldWebhookEvent,
            Telnyx::CallInitiatedWebhookEvent,
            Telnyx::CallLeftQueueWebhookEvent,
            Telnyx::CallMachineDetectionEndedWebhookEvent,
            Telnyx::CallMachineGreetingEndedWebhookEvent,
            Telnyx::CallMachinePremiumCallScreeningDetectedWebhookEvent,
            Telnyx::CallMachinePremiumDetectionEndedWebhookEvent,
            Telnyx::CallMachinePremiumDetectionStartedWebhookEvent,
            Telnyx::CallMachinePremiumGreetingEndedWebhookEvent,
            Telnyx::CallPaymentCompletedWebhookEvent,
            Telnyx::CallPaymentProgressWebhookEvent,
            Telnyx::CallPlaybackEndedWebhookEvent,
            Telnyx::CallPlaybackStartedWebhookEvent,
            Telnyx::CallRecordingErrorWebhookEvent,
            Telnyx::CallRecordingSavedWebhookEvent,
            Telnyx::CallRecordingTranscriptionSavedWebhookEvent,
            Telnyx::CallReferCompletedWebhookEvent,
            Telnyx::CallReferFailedWebhookEvent,
            Telnyx::CallReferStartedWebhookEvent,
            Telnyx::CallSiprecFailedWebhookEvent,
            Telnyx::CallSiprecStartedWebhookEvent,
            Telnyx::CallSiprecStoppedWebhookEvent,
            Telnyx::CallSpeakEndedWebhookEvent,
            Telnyx::CallSpeakStartedWebhookEvent,
            Telnyx::CallStreamingFailedWebhookEvent,
            Telnyx::CallStreamingStartedWebhookEvent,
            Telnyx::CallStreamingStoppedWebhookEvent,
            Telnyx::CallUnholdWebhookEvent,
            Telnyx::CampaignStatusUpdate,
            Telnyx::ConferenceCreatedWebhookEvent,
            Telnyx::ConferenceEndedWebhookEvent,
            Telnyx::ConferenceFloorChanged,
            Telnyx::ConferenceParticipantJoinedWebhookEvent,
            Telnyx::ConferenceParticipantLeftWebhookEvent,
            Telnyx::ConferenceParticipantPlaybackEndedWebhookEvent,
            Telnyx::ConferenceParticipantPlaybackStartedWebhookEvent,
            Telnyx::ConferenceParticipantSpeakEndedWebhookEvent,
            Telnyx::ConferenceParticipantSpeakStartedWebhookEvent,
            Telnyx::ConferencePlaybackEndedWebhookEvent,
            Telnyx::ConferencePlaybackStartedWebhookEvent,
            Telnyx::ConferenceRecordingSavedWebhookEvent,
            Telnyx::ConferenceSpeakEndedWebhookEvent,
            Telnyx::ConferenceSpeakStartedWebhookEvent,
            Telnyx::DeliveryUpdateWebhookEvent,
            Telnyx::FaxDelivered,
            Telnyx::FaxFailed,
            Telnyx::FaxMediaProcessed,
            Telnyx::FaxQueued,
            Telnyx::FaxSendingStarted,
            Telnyx::HostedNumberOrderEventWebhookEvent,
            Telnyx::InboundMessageWebhookEvent,
            Telnyx::NumberOrderStatusUpdate,
            Telnyx::NumberReputationExternalVerificationStatusChangedWebhookEvent,
            Telnyx::NumberReputationNumberFlaggedWebhookEvent,
            Telnyx::NumberReputationNumberRemovedWebhookEvent,
            Telnyx::RecordingDeletedWebhookEvent,
            Telnyx::RecordingDeletionFailedWebhookEvent,
            Telnyx::RecordingExportFailedWebhookEvent,
            Telnyx::RecordingExportedWebhookEvent,
            Telnyx::ReplacedLinkClickWebhookEvent,
            Telnyx::SessionStatusChangedWebhookEvent,
            Telnyx::TranscriptCompletedWebhookEvent,
            Telnyx::TranscriptDeletedWebhookEvent,
            Telnyx::TranscriptionWebhookEvent,
            Telnyx::WhatsappAccountUpdate,
            Telnyx::WhatsappMessageEcho,
            Telnyx::WhatsappWabaAddedWebhookEvent
          )
        end

      sig do
        override.returns(T::Array[Telnyx::UnsafeUnwrapWebhookEvent::Variants])
      end
      def self.variants
      end
    end
  end
end
