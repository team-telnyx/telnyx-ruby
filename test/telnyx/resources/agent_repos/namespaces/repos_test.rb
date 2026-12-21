# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::AgentRepos::Namespaces::ReposTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.create("namespace", name: "run-42")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoCreateResponse
    end
  end

  def test_retrieve_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.retrieve("name", namespace: "namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveResponse
    end
  end

  def test_update_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.update("name", namespace: "namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoUpdateResponse
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.list("namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoListResponse
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.delete("name", namespace: "namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoDeleteResponse
    end
  end

  def test_commits_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.namespaces.repos.commits(
        "name",
        namespace: "namespace",
        author: {email: "agent@example.com", name: "agent"},
        branch: "main",
        changes: [{path: "config.json"}],
        message: "Add config"
      )

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoCommitsResponse
    end
  end

  def test_compact_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.compact("name", namespace: "namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoCompactResponse
    end
  end

  def test_fork__required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.namespaces.repos.fork_("name", namespace: "namespace", body_name: "run-43")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoForkResponse
    end
  end

  def test_import_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.import("name", namespace: "namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoImportResponse
    end
  end

  def test_retrieve_blob_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.namespaces.repos.retrieve_blob(
        "ecc2efdd09bd231a9ad9bd2aada37aa7ccc3d38a",
        namespace: "namespace",
        name: "name"
      )

    assert_pattern do
      response => StringIO
    end
  end

  def test_retrieve_file_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.namespaces.repos.retrieve_file("name", namespace: "namespace", path: "path")

    assert_pattern do
      response => StringIO
    end
  end

  def test_retrieve_get_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.namespaces.repos.retrieve_get(
        "ecc2efdd09bd231a9ad9bd2aada37aa7ccc3d38a",
        namespace: "namespace",
        name: "name"
      )

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGetResponse
    end
  end

  def test_retrieve_get_3_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.namespaces.repos.retrieve_get_3(
        "ecc2efdd09bd231a9ad9bd2aada37aa7ccc3d38a",
        namespace: "namespace",
        name: "name"
      )

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGet3Response
    end
  end

  def test_retrieve_log_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.retrieve_log("name", namespace: "namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveLogResponse
    end
  end

  def test_retrieve_raw_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.namespaces.repos.retrieve_raw(
        "name",
        namespace: "namespace",
        ref: "ref",
        path: "path"
      )

    assert_pattern do
      response => StringIO
    end
  end

  def test_retrieve_refs_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.retrieve_refs("name", namespace: "namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveRefsResponse
    end
  end

  def test_retrieve_tokens_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.repos.retrieve_tokens("name", namespace: "namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Data]),
        meta: Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Meta
      }
    end
  end
end
