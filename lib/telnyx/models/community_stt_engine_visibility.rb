# frozen_string_literal: true

module Telnyx
  module Models
    # `private`: listed only for the owning organization, and usable only by it while
    # `status` is `draft` or `active`. `public`: once `status` is `active`, listed for
    # every organization via `GET /stt_integrations/discoverable` and usable by any
    # organization, by the engine's `name`. A public engine that is not `active`
    # (`draft`, `disabled` or `suspended`) is not usable by other organizations.
    module CommunitySttEngineVisibility
      extend Telnyx::Internal::Type::Enum

      PRIVATE = :private
      PUBLIC = :public

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
