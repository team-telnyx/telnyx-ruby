# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        module Repos
          class BranchCreateParams < Telnyx::Internal::Type::BaseModel
            extend Telnyx::Internal::Type::RequestParameters::Converter
            include Telnyx::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AgentRepos::Namespaces::Repos::BranchCreateParams,
                  Telnyx::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :namespace

            sig { returns(String) }
            attr_accessor :path_name

            # the new branch's name, without the refs/heads/ prefix; no empty name, no "..",
            # no space or ~^:?\*[, no backslash, no leading or trailing slash, no .lock suffix
            sig { returns(String) }
            attr_accessor :body_name

            # a ref or 40-character hex hash the branch starts at; empty or omitted means HEAD
            sig { returns(T.nilable(String)) }
            attr_reader :from

            sig { params(from: String).void }
            attr_writer :from

            sig do
              params(
                namespace: String,
                path_name: String,
                body_name: String,
                from: String,
                request_options: Telnyx::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              namespace:,
              path_name:,
              # the new branch's name, without the refs/heads/ prefix; no empty name, no "..",
              # no space or ~^:?\*[, no backslash, no leading or trailing slash, no .lock suffix
              body_name:,
              # a ref or 40-character hex hash the branch starts at; empty or omitted means HEAD
              from: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  namespace: String,
                  path_name: String,
                  body_name: String,
                  from: String,
                  request_options: Telnyx::RequestOptions
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
