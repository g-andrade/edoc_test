%% @doc module description
-module(edoc_test).

-export([public_function/1]).

-type public_type() :: term().
-export_type([public_type/0]).

-type private_type() :: term().

-spec public_function(public_type()) -> ok.
public_function(V) ->
    private_function(V).

-spec private_function(private_type()) -> ok.
private_function(_V) ->
    ok.
