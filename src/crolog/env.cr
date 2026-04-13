require "./lib_prolog"

module Crolog
  @@initialized = false

  def self.load
    unless @@initialized
      init_with_argv "#{__FILE__}", "--quiet"
      @@initialized = true
    end
  end

  def self.load(source)
    load()  # Ensure Prolog is initialized

    # Use consult/1 to load Prolog source file
    consult_predicate = LibProlog.predicate("consult", 1, nil)
    consult_terms = LibProlog.new_term_refs(1)

    # Create atom for filename
    LibProlog.put_atom_chars(consult_terms, source)

    query = LibProlog.open_query(nil, LibProlog::PL_Q_NORMAL, consult_predicate, consult_terms)
    result = LibProlog.next_solution(query)
    LibProlog.close_query(query)

    if result == 0
      puts "ERROR: Failed to consult file #{source}"
    end
  end

  def self.init_with_argv(*argv)
    LibProlog.initialise(argv.size, argv.to_a.map(&.to_unsafe))
  end

  def self.print_initialization
    if LibProlog.is_initialised(out argc_out, out argv_out)
      puts "Crolog initialized"
      puts " arguments:"
      0.to argc_out - 1 do |i|
        puts "  #{String.new(argv_out[i])}"
      end
    end
  end
end
