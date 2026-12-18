# typed: strong

module Telnyx
  module Models
    module Enterprises
      module Reputation
        class LoaListResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::Enterprises::Reputation::LoaListResponse,
                Telnyx::Internal::AnyHash
              )
            end

          sig do
            returns(
              Telnyx::Models::Enterprises::Reputation::LoaListResponse::Data
            )
          end
          attr_reader :data

          sig do
            params(
              data:
                Telnyx::Models::Enterprises::Reputation::LoaListResponse::Data::OrHash
            ).void
          end
          attr_writer :data

          sig do
            params(
              data:
                Telnyx::Models::Enterprises::Reputation::LoaListResponse::Data::OrHash
            ).returns(T.attached_class)
          end
          def self.new(data:)
          end

          sig do
            override.returns(
              {
                data:
                  Telnyx::Models::Enterprises::Reputation::LoaListResponse::Data
              }
            )
          end
          def to_hash
          end

          class Data < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::Enterprises::Reputation::LoaListResponse::Data,
                  Telnyx::Internal::AnyHash
                )
              end

            # `true` when the form appoints Telnyx as the enterprise's Caller Agent for the
            # FCC Reassigned Numbers Database (`reputation_loa_v2` and later). A signed LOA
            # with this appointment is required before numbers hosted with another provider
            # can be verified.
            sig { returns(T::Boolean) }
            attr_accessor :rnd_caller_agent_appointment

            # Name of the LOA form that `POST .../reputation/loa` renders today; the rendered
            # PDF is named `<template_version>.pdf`. Send it as `loa_template_version` with a
            # document generated from this form.
            sig { returns(String) }
            attr_accessor :template_version

            sig do
              params(
                rnd_caller_agent_appointment: T::Boolean,
                template_version: String
              ).returns(T.attached_class)
            end
            def self.new(
              # `true` when the form appoints Telnyx as the enterprise's Caller Agent for the
              # FCC Reassigned Numbers Database (`reputation_loa_v2` and later). A signed LOA
              # with this appointment is required before numbers hosted with another provider
              # can be verified.
              rnd_caller_agent_appointment:,
              # Name of the LOA form that `POST .../reputation/loa` renders today; the rendered
              # PDF is named `<template_version>.pdf`. Send it as `loa_template_version` with a
              # document generated from this form.
              template_version:
            )
            end

            sig do
              override.returns(
                {
                  rnd_caller_agent_appointment: T::Boolean,
                  template_version: String
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
