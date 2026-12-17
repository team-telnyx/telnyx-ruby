# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      # @see Telnyx::Resources::AgentRepos::Storage#list
      class StorageListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!method initialize(request_options: {})
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
