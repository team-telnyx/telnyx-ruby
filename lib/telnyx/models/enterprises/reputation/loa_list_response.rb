# frozen_string_literal: true

module Telnyx
  module Models
    module Enterprises
      module Reputation
        # @see Telnyx::Resources::Enterprises::Reputation::Loa#list
        class LoaListResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Telnyx::Models::Enterprises::Reputation::LoaListResponse::Data]
          required :data, -> { Telnyx::Models::Enterprises::Reputation::LoaListResponse::Data }

          # @!method initialize(data:)
          #   @param data [Telnyx::Models::Enterprises::Reputation::LoaListResponse::Data]

          # @see Telnyx::Models::Enterprises::Reputation::LoaListResponse#data
          class Data < Telnyx::Internal::Type::BaseModel
            # @!attribute rnd_caller_agent_appointment
            #   `true` when the form appoints Telnyx as the enterprise's Caller Agent for the
            #   FCC Reassigned Numbers Database (`reputation_loa_v2` and later). A signed LOA
            #   with this appointment is required before numbers hosted with another provider
            #   can be verified.
            #
            #   @return [Boolean]
            required :rnd_caller_agent_appointment, Telnyx::Internal::Type::Boolean

            # @!attribute template_version
            #   Name of the LOA form that `POST .../reputation/loa` renders today; the rendered
            #   PDF is named `<template_version>.pdf`. Send it as `loa_template_version` with a
            #   document generated from this form.
            #
            #   @return [String]
            required :template_version, String

            # @!method initialize(rnd_caller_agent_appointment:, template_version:)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Enterprises::Reputation::LoaListResponse::Data} for more
            #   details.
            #
            #   @param rnd_caller_agent_appointment [Boolean] `true` when the form appoints Telnyx as the enterprise's Caller Agent for the FC
            #
            #   @param template_version [String] Name of the LOA form that `POST .../reputation/loa` renders today; the rendered
          end
        end
      end
    end
  end
end
