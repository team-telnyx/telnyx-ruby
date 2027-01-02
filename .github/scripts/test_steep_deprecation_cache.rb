# frozen_string_literal: true

require "minitest/autorun"
require_relative "steep_deprecation_cache"

class SteepDeprecationCacheTest < Minitest::Test
  def test_reopened_modules_and_environment_isolation
    plain = RBS::Environment.new
    deprecated = RBS::Environment.new
    _, _, declarations = RBS::Parser.parse_signature(<<~RBS)
      module Example
      end
      %a{deprecated: use Replacement}
      module Example
      end
      module Other
      end
    RBS
    plain << declarations.first
    declarations.each { |decl| deprecated << decl }
    name = declarations.first.name.absolute!
    other = declarations.last.name.absolute!

    2.times do
      assert_nil(Steep::AnnotationsHelper.deprecated_type_name?(name, plain))
      annotation, message = Steep::AnnotationsHelper.deprecated_type_name?(name, deprecated)
      assert_same(declarations[1].annotations.first, annotation)
      assert_equal("use Replacement", message)
      assert_nil(Steep::AnnotationsHelper.deprecated_type_name?(other, deprecated))
    end
  end
end
