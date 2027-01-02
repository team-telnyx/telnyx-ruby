# frozen_string_literal: true

require "steep"

# Steep 1.10 scans every reopening of Telnyx and Models for each use of
# either name. A one-shot check has a fixed RBS environment per worker.
# Cache the annotation lookup (including nil), never the diagnostics.
if Steep::VERSION == "1.10.0"
  module SteepDeprecationCache
    def deprecated_type_name?(type_name, env)
      @deprecations ||= {}.compare_by_identity
      names = (@deprecations[env] ||= {})
      names.fetch(type_name) { names[type_name] = super }
    end
  end

  Steep::AnnotationsHelper.singleton_class.prepend(SteepDeprecationCache)
end
