# frozen_string_literal: true

module Telnyx
  module Models
    module PortingOrders
      # @see Telnyx::Resources::PortingOrders::AdditionalDocuments#list
      class PortingAdditionalDocument < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   Uniquely identifies this additional document
        #
        #   @return [String, nil]
        optional :id, String

        # @!attribute content_type
        #   The content type of the related document.
        #
        #   @return [String, nil]
        optional :content_type, String

        # @!attribute created_at
        #   ISO 8601 formatted date indicating when the resource was created.
        #
        #   @return [Time, nil]
        optional :created_at, Time

        # @!attribute document_id
        #   Identifies the associated document
        #
        #   @return [String, nil]
        optional :document_id, String

        # @!attribute document_type
        #   Identifies the type of additional document
        #
        #   @return [Symbol, Telnyx::Models::PortingOrders::PortingAdditionalDocument::DocumentType, nil]
        optional :document_type, enum: -> { Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType }

        # @!attribute filename
        #   The filename of the related document.
        #
        #   @return [String, nil]
        optional :filename, String

        # @!attribute porting_order_id
        #   Identifies the associated porting order
        #
        #   @return [String, nil]
        optional :porting_order_id, String

        # @!attribute reject_details
        #   Human-readable detail matching reject_reason; null unless validation_status is
        #   rejected.
        #
        #   @return [String, nil]
        optional :reject_details, String, nil?: true

        # @!attribute reject_reason
        #   Structured reason the document was rejected; null unless validation_status is
        #   rejected. other is used only for documents too large for automated processing
        #   (upload a smaller file or contact support).
        #
        #   @return [Symbol, Telnyx::Models::PortingOrders::PortingAdditionalDocument::RejectReason, nil]
        optional :reject_reason,
                 enum: -> { Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason },
                 nil?: true

        # @!attribute updated_at
        #   ISO 8601 formatted date indicating when the resource was updated.
        #
        #   @return [Time, nil]
        optional :updated_at, Time

        # @!attribute validation_status
        #   Document validation outcome. pending: the document passed sync checks and awaits
        #   a possible async AI verdict, or sync validation failed open on a newly inserted
        #   row (transient download error or unexpected exception — sync checks not known to
        #   have passed). An async verdict is possible only when the porting order is not in
        #   draft status, the document_validation_worker feature flag is enabled, the
        #   document type is invoice or csr, the row is not a re-upload conflict, and
        #   enqueue succeeded — otherwise the row keeps its sync verdict (pending stays
        #   pending; rejected stays rejected). Sync validation produces only pending or
        #   rejected; validated and validated_with_warnings are produced exclusively by the
        #   async validator. rejected is the document's most recent validation outcome — fix
        #   per reject_details and re-upload under a NEW document_id (re-posting the same
        #   porting_order_id + document_id + document_type is a conflict: the stored verdict
        #   is preserved and no new validation is enqueued) — and is not guaranteed
        #   permanent: a later successful async pass can overwrite it. Transient async
        #   download failures preserve the stored verdict.
        #
        #   @return [Symbol, Telnyx::Models::PortingOrders::PortingAdditionalDocument::ValidationStatus, nil]
        optional :validation_status,
                 enum: -> { Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus },
                 nil?: true

        response_only do
          # @!attribute record_type
          #   Identifies the type of the resource.
          #
          #   @return [String, nil]
          optional :record_type, String
        end

        # @!method initialize(id: nil, content_type: nil, created_at: nil, document_id: nil, document_type: nil, filename: nil, porting_order_id: nil, record_type: nil, reject_details: nil, reject_reason: nil, updated_at: nil, validation_status: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::PortingOrders::PortingAdditionalDocument} for more details.
        #
        #   @param id [String] Uniquely identifies this additional document
        #
        #   @param content_type [String] The content type of the related document.
        #
        #   @param created_at [Time] ISO 8601 formatted date indicating when the resource was created.
        #
        #   @param document_id [String] Identifies the associated document
        #
        #   @param document_type [Symbol, Telnyx::Models::PortingOrders::PortingAdditionalDocument::DocumentType] Identifies the type of additional document
        #
        #   @param filename [String] The filename of the related document.
        #
        #   @param porting_order_id [String] Identifies the associated porting order
        #
        #   @param record_type [String] Identifies the type of the resource.
        #
        #   @param reject_details [String, nil] Human-readable detail matching reject_reason; null unless validation_status is r
        #
        #   @param reject_reason [Symbol, Telnyx::Models::PortingOrders::PortingAdditionalDocument::RejectReason, nil] Structured reason the document was rejected; null unless validation_status is re
        #
        #   @param updated_at [Time] ISO 8601 formatted date indicating when the resource was updated.
        #
        #   @param validation_status [Symbol, Telnyx::Models::PortingOrders::PortingAdditionalDocument::ValidationStatus, nil] Document validation outcome. pending: the document passed sync checks and awaits

        # Identifies the type of additional document
        #
        # @see Telnyx::Models::PortingOrders::PortingAdditionalDocument#document_type
        module DocumentType
          extend Telnyx::Internal::Type::Enum

          LOA = :loa
          INVOICE = :invoice
          CSR = :csr
          OTHER = :other

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Structured reason the document was rejected; null unless validation_status is
        # rejected. other is used only for documents too large for automated processing
        # (upload a smaller file or contact support).
        #
        # @see Telnyx::Models::PortingOrders::PortingAdditionalDocument#reject_reason
        module RejectReason
          extend Telnyx::Internal::Type::Enum

          BLANK_OR_UNREADABLE = :blank_or_unreadable
          UNSUPPORTED_FORMAT = :unsupported_format
          CORRUPTED_FILE = :corrupted_file
          DATA_MISMATCH = :data_mismatch
          DOWNLOAD_FAILED = :download_failed
          OTHER = :other

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Document validation outcome. pending: the document passed sync checks and awaits
        # a possible async AI verdict, or sync validation failed open on a newly inserted
        # row (transient download error or unexpected exception — sync checks not known to
        # have passed). An async verdict is possible only when the porting order is not in
        # draft status, the document_validation_worker feature flag is enabled, the
        # document type is invoice or csr, the row is not a re-upload conflict, and
        # enqueue succeeded — otherwise the row keeps its sync verdict (pending stays
        # pending; rejected stays rejected). Sync validation produces only pending or
        # rejected; validated and validated_with_warnings are produced exclusively by the
        # async validator. rejected is the document's most recent validation outcome — fix
        # per reject_details and re-upload under a NEW document_id (re-posting the same
        # porting_order_id + document_id + document_type is a conflict: the stored verdict
        # is preserved and no new validation is enqueued) — and is not guaranteed
        # permanent: a later successful async pass can overwrite it. Transient async
        # download failures preserve the stored verdict.
        #
        # @see Telnyx::Models::PortingOrders::PortingAdditionalDocument#validation_status
        module ValidationStatus
          extend Telnyx::Internal::Type::Enum

          PENDING = :pending
          VALIDATED = :validated
          VALIDATED_WITH_WARNINGS = :validated_with_warnings
          REJECTED = :rejected

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
