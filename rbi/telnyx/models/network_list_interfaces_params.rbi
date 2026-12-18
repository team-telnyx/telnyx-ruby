# typed: strong

module Telnyx
  module Models
    class NetworkListInterfacesParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::NetworkListInterfacesParams, Telnyx::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      # Consolidated filter parameter (deepObject style). Originally: filter[name],
      # filter[type], filter[status]
      sig { returns(T.nilable(Telnyx::NetworkListInterfacesParams::Filter)) }
      attr_reader :filter

      sig do
        params(filter: Telnyx::NetworkListInterfacesParams::Filter::OrHash).void
      end
      attr_writer :filter

      sig { returns(T.nilable(Integer)) }
      attr_reader :page_number

      sig { params(page_number: Integer).void }
      attr_writer :page_number

      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      sig do
        params(
          id: String,
          filter: Telnyx::NetworkListInterfacesParams::Filter::OrHash,
          page_number: Integer,
          page_size: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # Consolidated filter parameter (deepObject style). Originally: filter[name],
        # filter[type], filter[status]
        filter: nil,
        page_number: nil,
        page_size: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            filter: Telnyx::NetworkListInterfacesParams::Filter,
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      class Filter < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::NetworkListInterfacesParams::Filter,
              Telnyx::Internal::AnyHash
            )
          end

        # The interface name to filter on.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # The interface type to filter on.
        sig { returns(T.nilable(String)) }
        attr_reader :type

        sig { params(type: String).void }
        attr_writer :type

        # Consolidated filter parameter (deepObject style). Originally: filter[name],
        # filter[type], filter[status]
        sig { params(name: String, type: String).returns(T.attached_class) }
        def self.new(
          # The interface name to filter on.
          name: nil,
          # The interface type to filter on.
          type: nil
        )
        end

        sig do
          override.returns(
            {
              name: String,
              status:
                Telnyx::NetworkListInterfacesParams::Filter::Status::OrSymbol,
              type: String
            }
          )
        end
        def to_hash
        end

        # The interface status to filter on.
        module Status
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::NetworkListInterfacesParams::Filter::Status)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CREATED =
            T.let(
              :created,
              Telnyx::NetworkListInterfacesParams::Filter::Status::TaggedSymbol
            )
          PROVISIONING =
            T.let(
              :provisioning,
              Telnyx::NetworkListInterfacesParams::Filter::Status::TaggedSymbol
            )
          PROVISIONED =
            T.let(
              :provisioned,
              Telnyx::NetworkListInterfacesParams::Filter::Status::TaggedSymbol
            )
          DELETING =
            T.let(
              :deleting,
              Telnyx::NetworkListInterfacesParams::Filter::Status::TaggedSymbol
            )
          FAILED =
            T.let(
              :failed,
              Telnyx::NetworkListInterfacesParams::Filter::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::NetworkListInterfacesParams::Filter::Status::TaggedSymbol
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
