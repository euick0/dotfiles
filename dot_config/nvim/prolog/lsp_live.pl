% Loaded by lua/plugins/prolog.lua on top of the lsp_server pack (3.18.1),
% patching bugs in it without editing the installed pack.

:- use_module(library(lsp_server)).

% lsp_server calls lsp_utils:predicate_help/3, which is commented out
% upstream, so every completion request throws. Declaring it (no clauses)
% makes the call fail and the server falls back to plain args.
:- dynamic(lsp_utils:predicate_help/3).

% Semantic highlighting walks back line by line looking for a line that
% parses, with no lower bound. When nothing above the cursor parses (e.g.
% an unfinished clause while typing) it counts down forever: the server
% pins a CPU, stops answering, and the last diagnostics (the syntax error
% from mid-typing) stay on screen after you've fixed the code.
:- wrap_predicate(lsp_colours:nearest_term_start(Stream, Line, Start),
                  stop_at_first_line, Wrapped,
                  (   Line =< 1
                  ->  Start = 1
                  ;   Wrapped
                  )).

% Text tracked for completion/highlighting would otherwise outlive the
% buffer and shadow the file if it is changed outside the editor
:- wrap_predicate(lsp_server:handle_msg(Method, Msg, Resp),
                  forget_closed_text, Wrapped,
                  ( forget_closed_text(Method, Msg), Wrapped )).

forget_closed_text("textDocument/didClose", Msg) :- !,
    lsp_utils:url_path(Msg.params.textDocument.uri, Path),
    retractall(lsp_changes:doc_text(Path, _)).
forget_closed_text(_, _).
