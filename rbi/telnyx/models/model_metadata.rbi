# typed: strong

module Telnyx
  module Models
    class ModelMetadata < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Telnyx::ModelMetadata, Telnyx::Internal::AnyHash) }

      # Model identifier. For open-source models, follows the
      # `{organization}/{model_name}` convention from Hugging Face (e.g.
      # `moonshotai/Kimi-K2.6`).
      sig { returns(String) }
      attr_accessor :id

      # Maximum total tokens (prompt + completion) supported by the model in a single
      # request.
      sig { returns(Integer) }
      attr_accessor :context_length

      # Timestamp at which the model was registered on Telnyx Inference (ISO 8601).
      sig { returns(Time) }
      attr_accessor :created

      # ISO language codes the model supports (e.g. `en`, `es`).
      sig { returns(T::Array[String]) }
      attr_accessor :languages

      # License the model is distributed under, e.g. `Apache 2.0`, `MIT`,
      # `Llama 3 Community License`.
      sig { returns(String) }
      attr_accessor :license

      # Organization that originally published the model, matching the prefix of `id`
      # for open-source models.
      sig { returns(String) }
      attr_accessor :organization

      # Owner of the model. `Telnyx` for Telnyx-hosted open-source models, the upstream
      # provider name for proxied models, or the Telnyx organization id for fine-tuned
      # models.
      sig { returns(String) }
      attr_accessor :owned_by

      # Total parameter count of the model.
      sig { returns(Integer) }
      attr_accessor :parameters

      # Billing tier the model belongs to. Used together with `pricing` to determine
      # cost per 1M tokens.
      sig { returns(Telnyx::ModelMetadata::Tier::TaggedSymbol) }
      attr_accessor :tier

      # Base model the fine-tuned model was trained from. Only set for fine-tuned
      # models.
      sig { returns(T.nilable(String)) }
      attr_accessor :base_model

      # Whether the model is in preview. New Telnyx-hosted models launch in preview; the
      # label is removed once the model is established.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :beta

      sig { params(beta: T::Boolean).void }
      attr_writer :beta

      # Short, human-readable summary of what the model is best suited for.
      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # Whether the model can be used as a base for fine-tuning. Fine-tuning jobs are no
      # longer served by the Telnyx API.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :is_fine_tunable

      sig { params(is_fine_tunable: T::Boolean).void }
      attr_writer :is_fine_tunable

      # Whether the model accepts image inputs in chat completions (multimodal vision
      # support).
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :is_vision_supported

      sig { params(is_vision_supported: T::Boolean).void }
      attr_writer :is_vision_supported

      # Model-specific completion-token ceiling. For Chat Completions, this value clamps
      # explicit output limits and the 8192 default when that default applies. Models
      # excluded from the default leave an omitted or null output limit unset for the
      # serving engine, even when this metadata declares a ceiling; see
      # `ChatCompletionRequest.max_tokens` for the hosted default and exclusion lists.
      # This field does not report the effective default. `null` means no separate
      # completion ceiling is declared; input and output together must still fit
      # `context_length`.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :max_completion_tokens

      # Object type. Always `model`.
      sig { returns(T.nilable(String)) }
      attr_reader :object

      sig { params(object: String).void }
      attr_writer :object

      # Human-readable parameter count, e.g. `1.0T`, `753.9B`, `8B`.
      sig { returns(T.nilable(String)) }
      attr_accessor :parameters_str

      # Mapping of token kind to price, as strings to preserve precision. Typical keys
      # are `prompt`, `cached_prompt`, and `completion`. When pricing is available the
      # block also includes `currency` (ISO 4217 code matching the account's configured
      # billing currency) and `unit` (the denomination the prices are quoted in,
      # currently always `1M_tokens` for token-priced models).
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :pricing

      sig { params(pricing: T::Hash[Symbol, String]).void }
      attr_writer :pricing

      # Whether Telnyx currently recommends this model as the LLM powering a Telnyx AI
      # Assistant.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :recommended_for_assistants

      sig { params(recommended_for_assistants: T::Boolean).void }
      attr_writer :recommended_for_assistants

      # Public region names where the model is currently deployed (e.g. `us-central-1`,
      # `eu-central-1`).
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :regions

      sig { params(regions: T::Array[String]).void }
      attr_writer :regions

      # Service tiers supported by this Telnyx-hosted model. Use one of these values as
      # `service_tier` in Chat Completions or Responses requests. This field is omitted
      # for externally hosted models.
      sig do
        returns(
          T.nilable(T::Array[Telnyx::ModelMetadata::ServiceTier::TaggedSymbol])
        )
      end
      attr_reader :service_tiers

      sig do
        params(
          service_tiers: T::Array[Telnyx::ModelMetadata::ServiceTier::OrSymbol]
        ).void
      end
      attr_writer :service_tiers

      # Reasoning-effort values this reasoning model accepts on Chat Completions and
      # Responses (`reasoning.effort`). Use one of these values as `reasoning_effort`;
      # any other value is rejected with a `400` error naming the value and the
      # supported set. This field is omitted for models that do not reason.
      sig do
        returns(
          T.nilable(
            T::Array[
              Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
            ]
          )
        )
      end
      attr_reader :supported_reasoning_efforts

      sig do
        params(
          supported_reasoning_efforts:
            T::Array[Telnyx::ModelMetadata::SupportedReasoningEffort::OrSymbol]
        ).void
      end
      attr_writer :supported_reasoning_efforts

      # Primary task the model is intended for, e.g. `text-generation`,
      # `audio-text-to-text`, `feature-extraction` (embeddings).
      sig { returns(T.nilable(String)) }
      attr_reader :task

      sig { params(task: String).void }
      attr_writer :task

      # Metadata for a model available on Telnyx Inference. Returned by
      # `GET /v2/ai/openai/models` (and the deprecated `GET /v2/ai/models`). Open-source
      # models live under their Hugging Face organization (e.g. `moonshotai/Kimi-K2.6`,
      # `zai-org/GLM-5.1-FP8`, `MiniMaxAI/MiniMax-M2.7`); fine-tuned models are owned by
      # the Telnyx organization that trained them.
      sig do
        params(
          id: String,
          context_length: Integer,
          created: Time,
          languages: T::Array[String],
          license: String,
          organization: String,
          owned_by: String,
          parameters: Integer,
          tier: Telnyx::ModelMetadata::Tier::OrSymbol,
          base_model: T.nilable(String),
          beta: T::Boolean,
          description: T.nilable(String),
          is_fine_tunable: T::Boolean,
          is_vision_supported: T::Boolean,
          max_completion_tokens: T.nilable(Integer),
          object: String,
          parameters_str: T.nilable(String),
          pricing: T::Hash[Symbol, String],
          recommended_for_assistants: T::Boolean,
          regions: T::Array[String],
          service_tiers: T::Array[Telnyx::ModelMetadata::ServiceTier::OrSymbol],
          supported_reasoning_efforts:
            T::Array[Telnyx::ModelMetadata::SupportedReasoningEffort::OrSymbol],
          task: String
        ).returns(T.attached_class)
      end
      def self.new(
        # Model identifier. For open-source models, follows the
        # `{organization}/{model_name}` convention from Hugging Face (e.g.
        # `moonshotai/Kimi-K2.6`).
        id:,
        # Maximum total tokens (prompt + completion) supported by the model in a single
        # request.
        context_length:,
        # Timestamp at which the model was registered on Telnyx Inference (ISO 8601).
        created:,
        # ISO language codes the model supports (e.g. `en`, `es`).
        languages:,
        # License the model is distributed under, e.g. `Apache 2.0`, `MIT`,
        # `Llama 3 Community License`.
        license:,
        # Organization that originally published the model, matching the prefix of `id`
        # for open-source models.
        organization:,
        # Owner of the model. `Telnyx` for Telnyx-hosted open-source models, the upstream
        # provider name for proxied models, or the Telnyx organization id for fine-tuned
        # models.
        owned_by:,
        # Total parameter count of the model.
        parameters:,
        # Billing tier the model belongs to. Used together with `pricing` to determine
        # cost per 1M tokens.
        tier:,
        # Base model the fine-tuned model was trained from. Only set for fine-tuned
        # models.
        base_model: nil,
        # Whether the model is in preview. New Telnyx-hosted models launch in preview; the
        # label is removed once the model is established.
        beta: nil,
        # Short, human-readable summary of what the model is best suited for.
        description: nil,
        # Whether the model can be used as a base for fine-tuning. Fine-tuning jobs are no
        # longer served by the Telnyx API.
        is_fine_tunable: nil,
        # Whether the model accepts image inputs in chat completions (multimodal vision
        # support).
        is_vision_supported: nil,
        # Model-specific completion-token ceiling. For Chat Completions, this value clamps
        # explicit output limits and the 8192 default when that default applies. Models
        # excluded from the default leave an omitted or null output limit unset for the
        # serving engine, even when this metadata declares a ceiling; see
        # `ChatCompletionRequest.max_tokens` for the hosted default and exclusion lists.
        # This field does not report the effective default. `null` means no separate
        # completion ceiling is declared; input and output together must still fit
        # `context_length`.
        max_completion_tokens: nil,
        # Object type. Always `model`.
        object: nil,
        # Human-readable parameter count, e.g. `1.0T`, `753.9B`, `8B`.
        parameters_str: nil,
        # Mapping of token kind to price, as strings to preserve precision. Typical keys
        # are `prompt`, `cached_prompt`, and `completion`. When pricing is available the
        # block also includes `currency` (ISO 4217 code matching the account's configured
        # billing currency) and `unit` (the denomination the prices are quoted in,
        # currently always `1M_tokens` for token-priced models).
        pricing: nil,
        # Whether Telnyx currently recommends this model as the LLM powering a Telnyx AI
        # Assistant.
        recommended_for_assistants: nil,
        # Public region names where the model is currently deployed (e.g. `us-central-1`,
        # `eu-central-1`).
        regions: nil,
        # Service tiers supported by this Telnyx-hosted model. Use one of these values as
        # `service_tier` in Chat Completions or Responses requests. This field is omitted
        # for externally hosted models.
        service_tiers: nil,
        # Reasoning-effort values this reasoning model accepts on Chat Completions and
        # Responses (`reasoning.effort`). Use one of these values as `reasoning_effort`;
        # any other value is rejected with a `400` error naming the value and the
        # supported set. This field is omitted for models that do not reason.
        supported_reasoning_efforts: nil,
        # Primary task the model is intended for, e.g. `text-generation`,
        # `audio-text-to-text`, `feature-extraction` (embeddings).
        task: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            context_length: Integer,
            created: Time,
            languages: T::Array[String],
            license: String,
            organization: String,
            owned_by: String,
            parameters: Integer,
            tier: Telnyx::ModelMetadata::Tier::TaggedSymbol,
            base_model: T.nilable(String),
            beta: T::Boolean,
            description: T.nilable(String),
            is_fine_tunable: T::Boolean,
            is_vision_supported: T::Boolean,
            max_completion_tokens: T.nilable(Integer),
            object: String,
            parameters_str: T.nilable(String),
            pricing: T::Hash[Symbol, String],
            recommended_for_assistants: T::Boolean,
            regions: T::Array[String],
            service_tiers:
              T::Array[Telnyx::ModelMetadata::ServiceTier::TaggedSymbol],
            supported_reasoning_efforts:
              T::Array[
                Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
              ],
            task: String
          }
        )
      end
      def to_hash
      end

      # Billing tier the model belongs to. Used together with `pricing` to determine
      # cost per 1M tokens.
      module Tier
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::ModelMetadata::Tier) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SMALL = T.let(:small, Telnyx::ModelMetadata::Tier::TaggedSymbol)
        MEDIUM = T.let(:medium, Telnyx::ModelMetadata::Tier::TaggedSymbol)
        LARGE = T.let(:large, Telnyx::ModelMetadata::Tier::TaggedSymbol)
        UNLISTED = T.let(:unlisted, Telnyx::ModelMetadata::Tier::TaggedSymbol)

        sig do
          override.returns(T::Array[Telnyx::ModelMetadata::Tier::TaggedSymbol])
        end
        def self.values
        end
      end

      module ServiceTier
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::ModelMetadata::ServiceTier) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DEFAULT =
          T.let(:default, Telnyx::ModelMetadata::ServiceTier::TaggedSymbol)
        PRIORITY =
          T.let(:priority, Telnyx::ModelMetadata::ServiceTier::TaggedSymbol)
        FLEX = T.let(:flex, Telnyx::ModelMetadata::ServiceTier::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Telnyx::ModelMetadata::ServiceTier::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      module SupportedReasoningEffort
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::ModelMetadata::SupportedReasoningEffort)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        NONE =
          T.let(
            :none,
            Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
          )
        MINIMAL =
          T.let(
            :minimal,
            Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
          )
        LOW =
          T.let(
            :low,
            Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
          )
        MEDIUM =
          T.let(
            :medium,
            Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
          )
        HIGH =
          T.let(
            :high,
            Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
          )
        XHIGH =
          T.let(
            :xhigh,
            Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
          )
        MAX =
          T.let(
            :max,
            Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::ModelMetadata::SupportedReasoningEffort::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
