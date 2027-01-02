# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      # Named sets of statements that the organization gives to users and service
      # accounts with grants.
      class Roles
        # The statements of a role, each allowing or denying a list of actions.
        # @return [Telnyx::Resources::Iam::Roles::Statements]
        attr_reader :statements

        # Creates a role with a name and an optional description. The name must be unique
        # in the organization, without regard to case. A new role allows nothing until it
        # has a statement. Add statements with `POST /v2/iam/roles/{role_id}/statements`,
        # and give the role to users and service accounts with `POST /v2/iam/grants`.
        #
        # Its action is `iam_roles.create`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        #
        # @overload create(name:, description: nil, request_options: {})
        #
        # @param name [String] The role's name, unique in the organization without regard to case.
        #
        # @param description [String, nil] What the role is for.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamRoleResponse]
        #
        # @see Telnyx::Models::Iam::RoleCreateParams
        def create(params)
          parsed, options = Telnyx::Iam::RoleCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: "iam/roles",
            body: parsed,
            model: Telnyx::Iam::IamRoleResponse,
            options: options
          )
        end

        # Returns one of the organization's roles. A role of another organization answers
        # `404`.
        #
        # Its action is `iam_roles.read`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        #
        # @overload retrieve(id, request_options: {})
        #
        # @param id [String] The role's ID.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamRoleResponse]
        #
        # @see Telnyx::Models::Iam::RoleRetrieveParams
        def retrieve(id, params = {})
          @client.request(
            method: :get,
            path: ["iam/roles/%1$s", id],
            model: Telnyx::Iam::IamRoleResponse,
            options: params[:request_options]
          )
        end

        # Changes a role's name, its description, or both. A field left out keeps its
        # value. What a role allows is changed through its statements.
        #
        # Its action is `iam_roles.update`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        #
        # @overload update(id, description: nil, name: nil, request_options: {})
        #
        # @param id [String] The role's ID.
        #
        # @param description [String, nil] The role's new description.
        #
        # @param name [String] The role's new name, unique in the organization without regard to case.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamRoleResponse]
        #
        # @see Telnyx::Models::Iam::RoleUpdateParams
        def update(id, params = {})
          parsed, options = Telnyx::Iam::RoleUpdateParams.dump_request(params)
          @client.request(
            method: :patch,
            path: ["iam/roles/%1$s", id],
            body: parsed,
            model: Telnyx::Iam::IamRoleResponse,
            options: options
          )
        end

        # Lists the organization's roles, newest first.
        #
        # Its action is `iam_roles.read`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        #
        # @overload list(page_number: nil, page_size: nil, request_options: {})
        #
        # @param page_number [Integer] The page to return, counting from 1.
        #
        # @param page_size [Integer] The number of results per page.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::IamRole>]
        #
        # @see Telnyx::Models::Iam::RoleListParams
        def list(params = {})
          parsed, options = Telnyx::Iam::RoleListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "iam/roles",
            query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
            page: Telnyx::Internal::DefaultFlatPagination,
            model: Telnyx::Iam::IamRole,
            options: options
          )
        end

        # Deletes a role and its statements. A role that is still granted to a user or a
        # service account cannot be deleted and answers `409`, so revoke its grants first.
        #
        # Its action is `iam_roles.delete`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        #
        # @overload delete(id, request_options: {})
        #
        # @param id [String] The role's ID.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamRoleResponse]
        #
        # @see Telnyx::Models::Iam::RoleDeleteParams
        def delete(id, params = {})
          @client.request(
            method: :delete,
            path: ["iam/roles/%1$s", id],
            model: Telnyx::Iam::IamRoleResponse,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
          @statements = Telnyx::Resources::Iam::Roles::Statements.new(client: client)
        end
      end
    end
  end
end
