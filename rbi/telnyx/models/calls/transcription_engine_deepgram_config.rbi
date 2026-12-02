# typed: strong

module Telnyx
  module Models
    module Calls
      # Deepgram Nova-2 specialty models: `deepgram/nova-2-medical` (medical vocabulary)
      # and `deepgram/nova-2-phonecall` (low-bandwidth phone audio). English only.
      module TranscriptionEngineDeepgramConfig
        extend Telnyx::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Telnyx::Calls::DeepgramNova2Config,
              Telnyx::Calls::DeepgramNova3Config,
              Telnyx::Calls::DeepgramNova3MedicalConfig,
              Telnyx::Calls::DeepgramFluxConfig,
              Telnyx::Calls::DeepgramFluxMultiConfig,
              Telnyx::Calls::DeepgramNova2SpecialtyConfig
            )
          end

        sig do
          override.returns(
            T::Array[Telnyx::Calls::TranscriptionEngineDeepgramConfig::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
