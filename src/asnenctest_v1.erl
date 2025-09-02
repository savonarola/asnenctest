-module(asnenctest_v1).

-include("../gen_src/TestV1.hrl").

-export([encode/1, decode/1]).

encode(N1) ->
  'TestV1':encode('Test', #'Test'{v1Field = N1}).

decode(Test) ->
  'TestV1':decode('Test', Test).

