# typed: strong

module Telnyx
  module Models
    module Iam
      module Settings
        class IamError < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Telnyx::Iam::Settings::IamError, Telnyx::Internal::AnyHash)
            end

          # The Telnyx error code.
          sig { returns(String) }
          attr_accessor :code

          # A short summary of the error.
          sig { returns(String) }
          attr_accessor :title

          # What went wrong.
          sig { returns(T.nilable(String)) }
          attr_reader :detail

          sig { params(detail: String).void }
          attr_writer :detail

          sig { returns(T.nilable(Telnyx::Iam::Settings::IamError::Meta)) }
          attr_reader :meta

          sig do
            params(meta: Telnyx::Iam::Settings::IamError::Meta::OrHash).void
          end
          attr_writer :meta

          # The part of the request that caused the error.
          sig { returns(T.nilable(Telnyx::Iam::Settings::IamError::Source)) }
          attr_reader :source

          sig do
            params(source: Telnyx::Iam::Settings::IamError::Source::OrHash).void
          end
          attr_writer :source

          sig do
            params(
              code: String,
              title: String,
              detail: String,
              meta: Telnyx::Iam::Settings::IamError::Meta::OrHash,
              source: Telnyx::Iam::Settings::IamError::Source::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # The Telnyx error code.
            code:,
            # A short summary of the error.
            title:,
            # What went wrong.
            detail: nil,
            meta: nil,
            # The part of the request that caused the error.
            source: nil
          )
          end

          sig do
            override.returns(
              {
                code: String,
                title: String,
                detail: String,
                meta: Telnyx::Iam::Settings::IamError::Meta,
                source: Telnyx::Iam::Settings::IamError::Source
              }
            )
          end
          def to_hash
          end

          class Meta < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Iam::Settings::IamError::Meta,
                  Telnyx::Internal::AnyHash
                )
              end

            # The granted roles whose deny statements refused the request, when a role refused
            # it.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :denied_role_ids

            sig { params(denied_role_ids: T::Array[String]).void }
            attr_writer :denied_role_ids

            # The documentation page for the error code.
            sig { returns(T.nilable(String)) }
            attr_reader :url

            sig { params(url: String).void }
            attr_writer :url

            sig do
              params(denied_role_ids: T::Array[String], url: String).returns(
                T.attached_class
              )
            end
            def self.new(
              # The granted roles whose deny statements refused the request, when a role refused
              # it.
              denied_role_ids: nil,
              # The documentation page for the error code.
              url: nil
            )
            end

            sig do
              override.returns(
                { denied_role_ids: T::Array[String], url: String }
              )
            end
            def to_hash
            end
          end

          class Source < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Iam::Settings::IamError::Source,
                  Telnyx::Internal::AnyHash
                )
              end

            # A JSON pointer to the field that caused the error.
            sig { returns(T.nilable(String)) }
            attr_reader :pointer

            sig { params(pointer: String).void }
            attr_writer :pointer

            # The value that caused the error.
            sig { returns(T.nilable(T.anything)) }
            attr_reader :value

            sig { params(value: T.anything).void }
            attr_writer :value

            # The part of the request that caused the error.
            sig do
              params(pointer: String, value: T.anything).returns(
                T.attached_class
              )
            end
            def self.new(
              # A JSON pointer to the field that caused the error.
              pointer: nil,
              # The value that caused the error.
              value: nil
            )
            end

            sig { override.returns({ pointer: String, value: T.anything }) }
            def to_hash
            end
          end
        end
      end
    end
  end
end
