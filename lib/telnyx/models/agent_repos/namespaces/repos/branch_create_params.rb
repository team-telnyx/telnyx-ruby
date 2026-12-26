# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        module Repos
          # @see Telnyx::Resources::AgentRepos::Namespaces::Repos::Branches#create
          class BranchCreateParams < Telnyx::Internal::Type::BaseModel
            extend Telnyx::Internal::Type::RequestParameters::Converter
            include Telnyx::Internal::Type::RequestParameters

            # @!attribute namespace
            #
            #   @return [String]
            required :namespace, String

            # @!attribute path_name
            #
            #   @return [String]
            required :path_name, String

            # @!attribute body_name
            #   the new branch's name, without the refs/heads/ prefix; no empty name, no "..",
            #   no space or ~^:?\*[, no backslash, no leading or trailing slash, no .lock suffix
            #
            #   @return [String]
            required :body_name, String, api_name: :name

            # @!attribute from
            #   a ref or 40-character hex hash the branch starts at; empty or omitted means HEAD
            #
            #   @return [String, nil]
            optional :from, String

            # @!method initialize(namespace:, path_name:, body_name:, from: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::AgentRepos::Namespaces::Repos::BranchCreateParams} for more
            #   details.
            #
            #   @param namespace [String]
            #
            #   @param path_name [String]
            #
            #   @param body_name [String] the new branch's name, without the refs/heads/ prefix; no empty name, no "..", n
            #
            #   @param from [String] a ref or 40-character hex hash the branch starts at; empty or omitted means HEAD
            #
            #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
