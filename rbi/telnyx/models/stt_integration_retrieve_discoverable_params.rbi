# typed: strong

module Telnyx
  module Models
    class SttIntegrationRetrieveDiscoverableParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Telnyx::SttIntegrationRetrieveDiscoverableParams,
            Telnyx::Internal::AnyHash
          )
        end

      # Consolidated page parameter (deepObject style). Originally: page[size],
      # page[number]
      sig do
        returns(
          T.nilable(Telnyx::SttIntegrationRetrieveDiscoverableParams::Page)
        )
      end
      attr_reader :page

      sig do
        params(
          page: Telnyx::SttIntegrationRetrieveDiscoverableParams::Page::OrHash
        ).void
      end
      attr_writer :page

      # Filter by status.
      sig { returns(T.nilable(Telnyx::CommunitySttEngineStatus::OrSymbol)) }
      attr_reader :status

      sig { params(status: Telnyx::CommunitySttEngineStatus::OrSymbol).void }
      attr_writer :status

      # Filter by visibility.
      sig { returns(T.nilable(Telnyx::CommunitySttEngineVisibility::OrSymbol)) }
      attr_reader :visibility

      sig do
        params(visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol).void
      end
      attr_writer :visibility

      sig do
        params(
          page: Telnyx::SttIntegrationRetrieveDiscoverableParams::Page::OrHash,
          status: Telnyx::CommunitySttEngineStatus::OrSymbol,
          visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Consolidated page parameter (deepObject style). Originally: page[size],
        # page[number]
        page: nil,
        # Filter by status.
        status: nil,
        # Filter by visibility.
        visibility: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            page: Telnyx::SttIntegrationRetrieveDiscoverableParams::Page,
            status: Telnyx::CommunitySttEngineStatus::OrSymbol,
            visibility: Telnyx::CommunitySttEngineVisibility::OrSymbol,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      class Page < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::SttIntegrationRetrieveDiscoverableParams::Page,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(T.nilable(Integer)) }
        attr_reader :number

        sig { params(number: Integer).void }
        attr_writer :number

        # Clamped to 1-100.
        sig { returns(T.nilable(Integer)) }
        attr_reader :size

        sig { params(size: Integer).void }
        attr_writer :size

        # Consolidated page parameter (deepObject style). Originally: page[size],
        # page[number]
        sig { params(number: Integer, size: Integer).returns(T.attached_class) }
        def self.new(
          number: nil,
          # Clamped to 1-100.
          size: nil
        )
        end

        sig { override.returns({ number: Integer, size: Integer }) }
        def to_hash
        end
      end
    end
  end
end
