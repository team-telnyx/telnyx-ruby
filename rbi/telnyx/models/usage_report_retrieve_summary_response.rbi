# typed: strong

module Telnyx
  module Models
    class UsageReportRetrieveSummaryResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::UsageReportRetrieveSummaryResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig do
        returns(
          T.nilable(
            T::Array[Telnyx::Models::UsageReportRetrieveSummaryResponse::Data]
          )
        )
      end
      attr_reader :data

      sig do
        params(
          data:
            T::Array[
              Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::OrHash
            ]
        ).void
      end
      attr_writer :data

      # The time range the summary covers, widened to whole UTC hours
      sig do
        returns(
          T.nilable(Telnyx::Models::UsageReportRetrieveSummaryResponse::Meta)
        )
      end
      attr_reader :meta

      sig do
        params(
          meta: Telnyx::Models::UsageReportRetrieveSummaryResponse::Meta::OrHash
        ).void
      end
      attr_writer :meta

      sig do
        params(
          data:
            T::Array[
              Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::OrHash
            ],
          meta: Telnyx::Models::UsageReportRetrieveSummaryResponse::Meta::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        data: nil,
        # The time range the summary covers, widened to whole UTC hours
        meta: nil
      )
      end

      sig do
        override.returns(
          {
            data:
              T::Array[
                Telnyx::Models::UsageReportRetrieveSummaryResponse::Data
              ],
            meta: Telnyx::Models::UsageReportRetrieveSummaryResponse::Meta
          }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::UsageReportRetrieveSummaryResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # Total cost per currency. Empty when the product records no cost
        sig do
          returns(
            T.nilable(
              T::Array[
                Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::Cost
              ]
            )
          )
        end
        attr_reader :costs

        sig do
          params(
            costs:
              T::Array[
                Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::Cost::OrHash
              ]
          ).void
        end
        attr_writer :costs

        # Product name, as accepted by the usage reports endpoint
        sig { returns(T.nilable(String)) }
        attr_reader :product

        sig { params(product: String).void }
        attr_writer :product

        # Number of usage records
        sig { returns(T.nilable(Integer)) }
        attr_reader :record_count

        sig { params(record_count: Integer).void }
        attr_writer :record_count

        # Usage of one product in the time range
        sig do
          params(
            costs:
              T::Array[
                Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::Cost::OrHash
              ],
            product: String,
            record_count: Integer
          ).returns(T.attached_class)
        end
        def self.new(
          # Total cost per currency. Empty when the product records no cost
          costs: nil,
          # Product name, as accepted by the usage reports endpoint
          product: nil,
          # Number of usage records
          record_count: nil
        )
        end

        sig do
          override.returns(
            {
              costs:
                T::Array[
                  Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::Cost
                ],
              product: String,
              record_count: Integer
            }
          )
        end
        def to_hash
        end

        class Cost < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::Cost,
                Telnyx::Internal::AnyHash
              )
            end

          # Total cost in that currency
          sig { returns(T.nilable(Float)) }
          attr_reader :amount

          sig { params(amount: Float).void }
          attr_writer :amount

          # ISO 4217 currency code
          sig { returns(T.nilable(String)) }
          attr_reader :currency

          sig { params(currency: String).void }
          attr_writer :currency

          # Total cost of one product in one currency
          sig do
            params(amount: Float, currency: String).returns(T.attached_class)
          end
          def self.new(
            # Total cost in that currency
            amount: nil,
            # ISO 4217 currency code
            currency: nil
          )
          end

          sig { override.returns({ amount: Float, currency: String }) }
          def to_hash
          end
        end
      end

      class Meta < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::UsageReportRetrieveSummaryResponse::Meta,
              Telnyx::Internal::AnyHash
            )
          end

        # End of the range counted (exclusive). UTC, YYYY-MM-DDThh:mm:ss.fffZ
        sig { returns(T.nilable(String)) }
        attr_reader :end_time

        sig { params(end_time: String).void }
        attr_writer :end_time

        # Start of the range counted (inclusive). UTC, YYYY-MM-DDThh:mm:ss.fffZ
        sig { returns(T.nilable(String)) }
        attr_reader :start_time

        sig { params(start_time: String).void }
        attr_writer :start_time

        # The time range the summary covers, widened to whole UTC hours
        sig do
          params(end_time: String, start_time: String).returns(T.attached_class)
        end
        def self.new(
          # End of the range counted (exclusive). UTC, YYYY-MM-DDThh:mm:ss.fffZ
          end_time: nil,
          # Start of the range counted (inclusive). UTC, YYYY-MM-DDThh:mm:ss.fffZ
          start_time: nil
        )
        end

        sig { override.returns({ end_time: String, start_time: String }) }
        def to_hash
        end
      end
    end
  end
end
