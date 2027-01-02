# frozen_string_literal: true

require "syntax_tree/rbs"

# Symbol#inspect accepts bare Unicode identifiers, but the RBS lexer does not.
# Retain a quoted spelling when formatting non-ASCII symbol literal types.
module RBSUnicodeSymbols
  def visit_literal_type(node)
    if node.literal.is_a?(Symbol) && !node.literal.to_s.ascii_only?
      q.text(":#{node.literal.to_s.inspect}")
    else
      super
    end
  end
end

SyntaxTree::RBS::Format.prepend(RBSUnicodeSymbols)
