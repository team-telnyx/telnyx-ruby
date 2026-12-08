# typed: strong

module Telnyx
  module Models
    module PortingOrders
      class PortingAdditionalDocument < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::PortingOrders::PortingAdditionalDocument,
              Telnyx::Internal::AnyHash
            )
          end

        # Uniquely identifies this additional document
        sig { returns(T.nilable(String)) }
        attr_reader :id

        sig { params(id: String).void }
        attr_writer :id

        # The content type of the related document.
        sig { returns(T.nilable(String)) }
        attr_reader :content_type

        sig { params(content_type: String).void }
        attr_writer :content_type

        # ISO 8601 formatted date indicating when the resource was created.
        sig { returns(T.nilable(Time)) }
        attr_reader :created_at

        sig { params(created_at: Time).void }
        attr_writer :created_at

        # Identifies the associated document
        sig { returns(T.nilable(String)) }
        attr_reader :document_id

        sig { params(document_id: String).void }
        attr_writer :document_id

        # Identifies the type of additional document
        sig do
          returns(
            T.nilable(
              Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType::TaggedSymbol
            )
          )
        end
        attr_reader :document_type

        sig do
          params(
            document_type:
              Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType::OrSymbol
          ).void
        end
        attr_writer :document_type

        # The filename of the related document.
        sig { returns(T.nilable(String)) }
        attr_reader :filename

        sig { params(filename: String).void }
        attr_writer :filename

        # Identifies the associated porting order
        sig { returns(T.nilable(String)) }
        attr_reader :porting_order_id

        sig { params(porting_order_id: String).void }
        attr_writer :porting_order_id

        # Human-readable detail matching reject_reason; null unless validation_status is
        # rejected.
        sig { returns(T.nilable(String)) }
        attr_accessor :reject_details

        # Structured reason the document was rejected; null unless validation_status is
        # rejected. other is used only for documents too large for automated processing
        # (upload a smaller file or contact support).
        sig do
          returns(
            T.nilable(
              Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::TaggedSymbol
            )
          )
        end
        attr_accessor :reject_reason

        # ISO 8601 formatted date indicating when the resource was updated.
        sig { returns(T.nilable(Time)) }
        attr_reader :updated_at

        sig { params(updated_at: Time).void }
        attr_writer :updated_at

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
        sig do
          returns(
            T.nilable(
              Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus::TaggedSymbol
            )
          )
        end
        attr_accessor :validation_status

        # Identifies the type of the resource.
        sig { returns(T.nilable(String)) }
        attr_reader :record_type

        sig { params(record_type: String).void }
        attr_writer :record_type

        sig do
          params(
            id: String,
            content_type: String,
            created_at: Time,
            document_id: String,
            document_type:
              Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType::OrSymbol,
            filename: String,
            porting_order_id: String,
            record_type: String,
            reject_details: T.nilable(String),
            reject_reason:
              T.nilable(
                Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::OrSymbol
              ),
            updated_at: Time,
            validation_status:
              T.nilable(
                Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus::OrSymbol
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # Uniquely identifies this additional document
          id: nil,
          # The content type of the related document.
          content_type: nil,
          # ISO 8601 formatted date indicating when the resource was created.
          created_at: nil,
          # Identifies the associated document
          document_id: nil,
          # Identifies the type of additional document
          document_type: nil,
          # The filename of the related document.
          filename: nil,
          # Identifies the associated porting order
          porting_order_id: nil,
          # Identifies the type of the resource.
          record_type: nil,
          # Human-readable detail matching reject_reason; null unless validation_status is
          # rejected.
          reject_details: nil,
          # Structured reason the document was rejected; null unless validation_status is
          # rejected. other is used only for documents too large for automated processing
          # (upload a smaller file or contact support).
          reject_reason: nil,
          # ISO 8601 formatted date indicating when the resource was updated.
          updated_at: nil,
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
          validation_status: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              content_type: String,
              created_at: Time,
              document_id: String,
              document_type:
                Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType::TaggedSymbol,
              filename: String,
              porting_order_id: String,
              record_type: String,
              reject_details: T.nilable(String),
              reject_reason:
                T.nilable(
                  Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::TaggedSymbol
                ),
              updated_at: Time,
              validation_status:
                T.nilable(
                  Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus::TaggedSymbol
                )
            }
          )
        end
        def to_hash
        end

        # Identifies the type of additional document
        module DocumentType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          LOA =
            T.let(
              :loa,
              Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType::TaggedSymbol
            )
          INVOICE =
            T.let(
              :invoice,
              Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType::TaggedSymbol
            )
          CSR =
            T.let(
              :csr,
              Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType::TaggedSymbol
            )
          OTHER =
            T.let(
              :other,
              Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Structured reason the document was rejected; null unless validation_status is
        # rejected. other is used only for documents too large for automated processing
        # (upload a smaller file or contact support).
        module RejectReason
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          BLANK_OR_UNREADABLE =
            T.let(
              :blank_or_unreadable,
              Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::TaggedSymbol
            )
          UNSUPPORTED_FORMAT =
            T.let(
              :unsupported_format,
              Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::TaggedSymbol
            )
          CORRUPTED_FILE =
            T.let(
              :corrupted_file,
              Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::TaggedSymbol
            )
          DATA_MISMATCH =
            T.let(
              :data_mismatch,
              Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::TaggedSymbol
            )
          DOWNLOAD_FAILED =
            T.let(
              :download_failed,
              Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::TaggedSymbol
            )
          OTHER =
            T.let(
              :other,
              Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason::TaggedSymbol
              ]
            )
          end
          def self.values
          end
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
        module ValidationStatus
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PENDING =
            T.let(
              :pending,
              Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus::TaggedSymbol
            )
          VALIDATED =
            T.let(
              :validated,
              Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus::TaggedSymbol
            )
          VALIDATED_WITH_WARNINGS =
            T.let(
              :validated_with_warnings,
              Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus::TaggedSymbol
            )
          REJECTED =
            T.let(
              :rejected,
              Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
