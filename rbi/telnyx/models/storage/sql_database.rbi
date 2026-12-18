# typed: strong

module Telnyx
  module Models
    module Storage
      class SqlDatabase < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Storage::SqlDatabase, Telnyx::Internal::AnyHash)
          end

        sig { returns(T.nilable(String)) }
        attr_reader :id

        sig { params(id: String).void }
        attr_writer :id

        sig { returns(T.nilable(Time)) }
        attr_reader :created_at

        sig { params(created_at: Time).void }
        attr_writer :created_at

        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        sig { returns(T.nilable(String)) }
        attr_reader :record_type

        sig { params(record_type: String).void }
        attr_writer :record_type

        # Region hosting the database, set at creation. Absent for databases hosted in the
        # platform's default region.
        sig { returns(T.nilable(String)) }
        attr_reader :region

        sig { params(region: String).void }
        attr_writer :region

        # Provisioning status. A database is usable once `status` is `provision_ok`. Once
        # deletion completes, the database no longer appears in the API.
        sig do
          returns(T.nilable(Telnyx::Storage::SqlDatabase::Status::TaggedSymbol))
        end
        attr_reader :status

        sig do
          params(status: Telnyx::Storage::SqlDatabase::Status::OrSymbol).void
        end
        attr_writer :status

        # Region holding the database's artifacts (export dumps and import upload slots),
        # mapped from `region` at create. Present only when `region` is set.
        sig { returns(T.nilable(String)) }
        attr_reader :storage_region

        sig { params(storage_region: String).void }
        attr_writer :storage_region

        sig { returns(T.nilable(Time)) }
        attr_reader :updated_at

        sig { params(updated_at: Time).void }
        attr_writer :updated_at

        sig do
          params(
            id: String,
            created_at: Time,
            name: String,
            record_type: String,
            region: String,
            status: Telnyx::Storage::SqlDatabase::Status::OrSymbol,
            storage_region: String,
            updated_at: Time
          ).returns(T.attached_class)
        end
        def self.new(
          id: nil,
          created_at: nil,
          name: nil,
          record_type: nil,
          # Region hosting the database, set at creation. Absent for databases hosted in the
          # platform's default region.
          region: nil,
          # Provisioning status. A database is usable once `status` is `provision_ok`. Once
          # deletion completes, the database no longer appears in the API.
          status: nil,
          # Region holding the database's artifacts (export dumps and import upload slots),
          # mapped from `region` at create. Present only when `region` is set.
          storage_region: nil,
          updated_at: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              name: String,
              record_type: String,
              region: String,
              status: Telnyx::Storage::SqlDatabase::Status::TaggedSymbol,
              storage_region: String,
              updated_at: Time
            }
          )
        end
        def to_hash
        end

        # Provisioning status. A database is usable once `status` is `provision_ok`. Once
        # deletion completes, the database no longer appears in the API.
        module Status
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::Storage::SqlDatabase::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PENDING =
            T.let(:pending, Telnyx::Storage::SqlDatabase::Status::TaggedSymbol)
          PROVISION_OK =
            T.let(
              :provision_ok,
              Telnyx::Storage::SqlDatabase::Status::TaggedSymbol
            )
          PROVISION_FAILED =
            T.let(
              :provision_failed,
              Telnyx::Storage::SqlDatabase::Status::TaggedSymbol
            )
          DELETING =
            T.let(:deleting, Telnyx::Storage::SqlDatabase::Status::TaggedSymbol)
          DELETE_FAILED =
            T.let(
              :delete_failed,
              Telnyx::Storage::SqlDatabase::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::Storage::SqlDatabase::Status::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
