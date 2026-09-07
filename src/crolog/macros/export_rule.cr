macro export_rule(expr)
  crolog_callback = -> (crolog_terms : LibProlog::Term) {
    {% for arg, index in expr.args %}
      {{arg.name}} = Crolog::Term.new(term_n(crolog_terms, {{index}}))
    {% end %}
    {{expr.body}}
  }
  LibProlog.register_foreign({{expr.name.stringify}}, {{expr.args.size}}, crolog_callback.pointer.as(LibProlog::PLFunction), LibProlog::PL_FA_VARARGS)
end
