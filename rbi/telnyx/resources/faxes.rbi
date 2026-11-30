# typed: strong

module Telnyx
  module Resources
    # Programmable fax command operations
    class Faxes
      # Programmable fax command operations
      sig { returns(Telnyx::Resources::Faxes::Actions) }
      attr_reader :actions

      # Send a fax. Each media file is validated on its own:
      #
      # - **File size:** up to 50,000,000 bytes (50 MB) during media processing. Word,
      #   RTF, and text files are measured after conversion to PDF. A larger file fails
      #   with `file_size_limit_exceeded`. Uploads in the multipart `contents` field are
      #   limited to 20 MB.
      # - **Page count:** up to 350 pages. A longer file fails with
      #   `page_count_limit_exceeded`.
      # - **Page dimensions:** each PDF page's width and height (its MediaBox multiplied
      #   by its `/UserUnit`) can currently be up to 48 in (3,456 points); exactly 48 in
      #   is accepted. A larger page fails with `page_dimension_limit_exceeded`.
      #
      # Validation runs asynchronously after this request returns `202` and before any
      # call is placed. A file that fails validation fails the fax, and the `fax.failed`
      # webhook carries the matching `failure_reason`. See
      # [Media requirements and limits](https://developers.telnyx.com/docs/programmable-fax/send-a-fax-api#media-requirements-and-limits).
      #
      # **Supported file formats:**
      #
      # - PDF (`application/pdf`)
      # - TIFF (`application/tiff`, `image/tiff`)
      # - JPEG (`image/jpeg`)
      # - PNG (`image/png`)
      # - Microsoft Word `.doc` (`application/msword`)
      # - Microsoft Word `.docx`
      #   (`application/vnd.openxmlformats-officedocument.wordprocessingml.document`)
      # - Rich Text Format `.rtf` (`application/rtf`)
      # - Plain text `.txt` (`text/plain`)
      #
      # **Expected Webhooks:**
      #
      # - `fax.queued`
      # - `fax.media.processed`
      # - `fax.sending.started`
      # - `fax.delivered`
      # - `fax.failed`
      sig do
        params(
          connection_id: String,
          from: String,
          to: String,
          black_threshold: Integer,
          client_state: String,
          from_display_name: String,
          media_name: String,
          media_url: String,
          monochrome: T::Boolean,
          preview_format: Telnyx::FaxCreateParams::PreviewFormat::OrSymbol,
          quality: Telnyx::Quality::OrSymbol,
          store_media: T::Boolean,
          store_preview: T::Boolean,
          t38_enabled: T::Boolean,
          webhook_url: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::FaxCreateResponse)
      end
      def create(
        # The connection ID to send the fax with.
        connection_id:,
        # The phone number, in E.164 format, the fax will be sent from.
        from:,
        # The phone number, in E.164 format, the fax will be sent to or SIP URI
        to:,
        # The black threshold percentage for monochrome faxes. Only applicable if
        # `monochrome` is set to `true`.
        black_threshold: nil,
        # Use this field to add state to every subsequent webhook. It must be a valid
        # Base-64 encoded string.
        client_state: nil,
        # The `from_display_name` string to be used as the caller id name (SIP From
        # Display Name) presented to the destination (`to` number). The string should have
        # a maximum of 128 characters, containing only letters, numbers, spaces, and
        # -\_~!.+ special characters. If ommited, the display name will be the same as the
        # number in the `from` field.
        from_display_name: nil,
        # The media_name used for the fax's media. Must point to a file previously
        # uploaded to api.telnyx.com/v2/media by the same user/organization. Supported
        # formats: PDF, TIFF, JPEG, PNG, DOC, DOCX, RTF, and TXT. media_name and
        # media_url/contents can't be submitted together.
        media_name: nil,
        # The URL (or list of URLs) to the fax document. Supported formats: PDF, TIFF,
        # JPEG, PNG, DOC, DOCX, RTF, and TXT. media_url and media_name/contents can't be
        # submitted together.
        media_url: nil,
        # The flag to enable monochrome, true black and white fax results.
        monochrome: nil,
        # The format for the preview file in case the `store_preview` is `true`.
        preview_format: nil,
        # The quality of the fax. The `ultra` settings provides the highest quality
        # available, but also present longer fax processing times. `ultra_light` is best
        # suited for images, wihle `ultra_dark` is best suited for text.
        quality: nil,
        # Should fax media be stored on temporary URL. It does not support media_name,
        # they can't be submitted together.
        store_media: nil,
        # Should fax preview be stored on temporary URL.
        store_preview: nil,
        # The flag to disable the T.38 protocol.
        t38_enabled: nil,
        # Use this field to override the URL to which Telnyx will send subsequent webhooks
        # for this fax.
        webhook_url: nil,
        request_options: {}
      )
      end

      # Returns the details of a single fax, including its current status.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::FaxRetrieveResponse)
      end
      def retrieve(
        # The unique identifier of a fax.
        id,
        request_options: {}
      )
      end

      # Retrieve a paginated list of faxes sent or received on your account.
      sig do
        params(
          filter: Telnyx::FaxListParams::Filter::OrHash,
          page_number: Integer,
          page_size: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Internal::DefaultFlatPagination[Telnyx::Fax])
      end
      def list(
        # Consolidated filter parameter (deepObject style). Originally:
        # filter[created_at][gte], filter[created_at][gt], filter[created_at][lte],
        # filter[created_at][lt], filter[direction][eq], filter[from][eq], filter[to][eq]
        filter: nil,
        page_number: nil,
        page_size: nil,
        request_options: {}
      )
      end

      # Delete a fax resource from your account.
      sig do
        params(id: String, request_options: Telnyx::RequestOptions::OrHash).void
      end
      def delete(
        # The unique identifier of a fax.
        id,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Telnyx::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
