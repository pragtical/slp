# Export the public part of the installed core RBS declarations.
require "rbs"
require "json"

# Extract the first prose paragraph suitable for a completion popup.
#
# @param comment [RBS::AST::Comment, nil]
# @return [String, nil]
def description(comment)
  return unless comment

  # The rdoc-file metadata and first sentence often share a paragraph.
  prose = comment.string.gsub(/<!--.*?-->/m, "").strip
  prose.split(/\n\s*\n/).each do |part|
    text = part.strip.gsub(/\s+/, " ")
    next if text.empty? || text.start_with?("```", "#", "|", "* ", "=>", "See also")
    next if text.include?("# =>") || text.include?("#=>")
    next unless text.match?(/[a-zA-Z]{3,}\s+\w+/)
    text = text[/\A.{12,450}?[.?!](?=\s|$)/] if text.length > 500
    return text if text
  end
  nil
end

# Convert one overload, resolving self and instance results to their owner.
#
# @param owner [String]
# @param name [Symbol, String]
# @param type [RBS::MethodType]
# @param comment [String, nil]
# @param shared [Boolean] Whether this is a singleton method.
# @return [Hash, nil]
def method_entry(owner, name, type, comment, shared)
  sig = type.to_s.sub(/^\[.*?\] /, "")
  return unless sig.start_with?("(")
  label, _, result = sig.rpartition(" -> ")
  return if result.empty?
  result = owner if %w[self instance].include?(result)
  item = { name: name, kind: "method", signature: label, typeref: result, description: comment }
  item[:static] = true if shared
  item
end

root = Gem::Specification.find_by_name("rbs").gem_dir
env = RBS::Environment.from_loader(RBS::EnvironmentLoader.new).resolve_type_names
builder = RBS::DefinitionBuilder.new(env: env)
records = []
Dir[File.join(root, "core", "*.rbs")].sort.each do |path|
  RBS::Parser.parse_signature(File.read(path))[2].each do |owner|
    next unless owner.respond_to?(:members)
    name = owner.name.to_s
    next unless name.match?(/^[A-Z]\w*(?:::[A-Z]\w*)*$/)
    entries = []
    public_api = true
    owner.members.each do |m|
      public_api = false if m.is_a?(RBS::AST::Members::Private)
      public_api = true if m.is_a?(RBS::AST::Members::Public)
      next unless public_api
      if m.is_a?(RBS::AST::Members::Alias)
        next unless m.new_name.to_s.match?(/^\w+[!?]?$/)
        # Resolve the complete class so aliases can refer to later declarations,
        # inherited methods and operators such as Hash#[]=.
        type = RBS::TypeName.parse("::#{name}")
        shared = m.kind == :singleton
        definition = shared ? builder.build_singleton(type) : builder.build_instance(type)
        target = definition.methods.fetch(m.new_name)
        next unless target.accessibility == :public
        text = description(m.comment) || target.comments.filter_map { |c| description(c) }.first
        help = ["Alias for `#{m.old_name}`.", text].compact.join(" ")
        target.method_types.each do |sig|
          entry = method_entry(name, m.new_name, sig, help, shared)
          entries << entry if entry
        end
        next
      end
      next unless m.is_a?(RBS::AST::Members::MethodDefinition)
      next unless m.name.to_s.match?(/^\w+[!?]?$/)
      m.overloads.each do |item|
        entry = method_entry(name, m.name, item.method_type, description(m.comment), m.kind == :singleton)
        next unless entry
        entries << entry
        entries << entry.merge(static: true) if m.kind == :singleton_instance
      end
    end
    next if entries.empty?
    record = { name: name, kind: "class", description: description(owner.comment), members: entries.uniq }
    bases = owner.members.grep(RBS::AST::Members::Include).map { |m| m.name.to_s }
    bases << owner.super_class.name.to_s if owner.respond_to?(:super_class) && owner.super_class
    record[:inherits] = bases.join(",") unless bases.empty?
    records << record
  end
end

puts JSON.generate(records)
