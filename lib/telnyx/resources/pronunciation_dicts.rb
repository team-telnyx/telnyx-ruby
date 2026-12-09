# frozen_string_literal: true

module Telnyx
  module Resources
    # Manage pronunciation dictionaries for text-to-speech synthesis. Dictionaries
    # contain alias items (text replacement) and phoneme items (IPA pronunciation
    # notation) that control how specific words are spoken.
    class PronunciationDicts
      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::PronunciationDictCreateParams} for more details.
      #
      # Create a new pronunciation dictionary for the authenticated organization. Each
      # dictionary contains a list of items that control how specific words are spoken.
      # Items can be alias type (text replacement) or phoneme type (IPA pronunciation
      # notation).
      #
      # As an alternative to providing items directly as JSON, you can upload a
      # dictionary file (PLS/XML or plain text format, max 20 MiB) using
      # multipart/form-data. PLS files use the standard W3C Pronunciation Lexicon
      # Specification XML format. Text files use a line-based format: `word=alias` for
      # aliases, `word:/phoneme/` for IPA phonemes.
      #
      # PLS import rules:
      #
      # - A `<lexeme>` with several `<grapheme>` elements becomes one item per grapheme,
      #   each with the lexeme's alias or phoneme. Graphemes in one lexeme that differ
      #   only by case become one item.
      # - The item limit counts items after this expansion.
      # - The same grapheme (ignoring case) in two lexemes returns 422.
      # - A lexeme with more than one `<alias>`, more than one `<phoneme>`, or both an
      #   alias and a phoneme returns 422.
      # - An element nested inside `<grapheme>`, `<alias>` or `<phoneme>` returns 422.
      # - A file with a `DOCTYPE` declaration returns 422.
      #
      # Limits:
      #
      # - Maximum 5,000 dictionaries per organization
      # - Maximum 2,000 items per dictionary
      # - Text: 1-200 characters and at most 1,600 bytes (UTF-8)
      # - Alias/phoneme value: 1-500 characters and at most 4,000 bytes (UTF-8)
      # - File upload: max 20 MiB (20,971,520 bytes)
      #
      # @overload create(items:, name:, request_options: {})
      #
      # @param items [Array<Telnyx::Models::PronunciationDictAliasItem, Telnyx::Models::PronunciationDictPhonemeItem>] List of pronunciation items (alias or phoneme type). 1-2,000 items. Each `text`
      #
      # @param name [String] Human-readable name. Must be unique within the organization.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::PronunciationDictResponse]
      #
      # @see Telnyx::Models::PronunciationDictCreateParams
      def create(params)
        parsed, options = Telnyx::PronunciationDictCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "pronunciation_dicts",
          body: parsed,
          model: Telnyx::PronunciationDictResponse,
          options: options
        )
      end

      # Retrieve a single pronunciation dictionary by ID.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] The UUID of the pronunciation dictionary.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::PronunciationDictResponse]
      #
      # @see Telnyx::Models::PronunciationDictRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["pronunciation_dicts/%1$s", id],
          model: Telnyx::PronunciationDictResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::PronunciationDictUpdateParams} for more details.
      #
      # Update the name and/or items of an existing pronunciation dictionary. The item
      # limits are the same as for create (maximum 2,000 items). Uses optimistic locking
      # — if the dictionary was modified concurrently, the request returns 409 Conflict.
      #
      # @overload update(id, items: nil, name: nil, request_options: {})
      #
      # @param id [String] The UUID of the pronunciation dictionary.
      #
      # @param items [Array<Telnyx::Models::PronunciationDictAliasItem, Telnyx::Models::PronunciationDictPhonemeItem>] Updated list of pronunciation items (alias or phoneme type). 1-2,000 items. Each
      #
      # @param name [String] Updated dictionary name.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::PronunciationDictResponse]
      #
      # @see Telnyx::Models::PronunciationDictUpdateParams
      def update(id, params = {})
        parsed, options = Telnyx::PronunciationDictUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["pronunciation_dicts/%1$s", id],
          body: parsed,
          model: Telnyx::PronunciationDictResponse,
          options: options
        )
      end

      # List all pronunciation dictionaries for the authenticated organization. Results
      # are paginated using offset-based pagination.
      #
      # @overload list(page_number: nil, page_size: nil, request_options: {})
      #
      # @param page_number [Integer] Page number (1-based). Defaults to 1.
      #
      # @param page_size [Integer] Number of results per page. Defaults to 20, maximum 250.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::PronunciationDictData>]
      #
      # @see Telnyx::Models::PronunciationDictListParams
      def list(params = {})
        parsed, options = Telnyx::PronunciationDictListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "pronunciation_dicts",
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::PronunciationDictData,
          options: options
        )
      end

      # Permanently delete a pronunciation dictionary.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] The UUID of the pronunciation dictionary.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Telnyx::Models::PronunciationDictDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["pronunciation_dicts/%1$s", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
