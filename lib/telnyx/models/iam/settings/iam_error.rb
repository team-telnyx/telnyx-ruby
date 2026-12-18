# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Settings
        class IamError < Telnyx::Internal::Type::BaseModel
          # @!attribute code
          #   The Telnyx error code.
          #
          #   @return [String]
          required :code, String

          # @!attribute title
          #   A short summary of the error.
          #
          #   @return [String]
          required :title, String

          # @!attribute detail
          #   What went wrong.
          #
          #   @return [String, nil]
          optional :detail, String

          # @!attribute meta
          #
          #   @return [Telnyx::Models::Iam::Settings::IamError::Meta, nil]
          optional :meta, -> { Telnyx::Iam::Settings::IamError::Meta }

          # @!attribute source
          #   The part of the request that caused the error.
          #
          #   @return [Telnyx::Models::Iam::Settings::IamError::Source, nil]
          optional :source, -> { Telnyx::Iam::Settings::IamError::Source }

          # @!method initialize(code:, title:, detail: nil, meta: nil, source: nil)
          #   @param code [String] The Telnyx error code.
          #
          #   @param title [String] A short summary of the error.
          #
          #   @param detail [String] What went wrong.
          #
          #   @param meta [Telnyx::Models::Iam::Settings::IamError::Meta]
          #
          #   @param source [Telnyx::Models::Iam::Settings::IamError::Source] The part of the request that caused the error.

          # @see Telnyx::Models::Iam::Settings::IamError#meta
          class Meta < Telnyx::Internal::Type::BaseModel
            # @!attribute denied_role_ids
            #   The granted roles whose deny statements refused the request, when a role refused
            #   it.
            #
            #   @return [Array<String>, nil]
            optional :denied_role_ids, Telnyx::Internal::Type::ArrayOf[String]

            # @!attribute url
            #   The documentation page for the error code.
            #
            #   @return [String, nil]
            optional :url, String

            # @!method initialize(denied_role_ids: nil, url: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Iam::Settings::IamError::Meta} for more details.
            #
            #   @param denied_role_ids [Array<String>] The granted roles whose deny statements refused the request, when a role refused
            #
            #   @param url [String] The documentation page for the error code.
          end

          # @see Telnyx::Models::Iam::Settings::IamError#source
          class Source < Telnyx::Internal::Type::BaseModel
            # @!attribute pointer
            #   A JSON pointer to the field that caused the error.
            #
            #   @return [String, nil]
            optional :pointer, String

            # @!attribute value
            #   The value that caused the error.
            #
            #   @return [Object, nil]
            optional :value, Telnyx::Internal::Type::Unknown

            # @!method initialize(pointer: nil, value: nil)
            #   The part of the request that caused the error.
            #
            #   @param pointer [String] A JSON pointer to the field that caused the error.
            #
            #   @param value [Object] The value that caused the error.
          end
        end
      end
    end
  end
end
