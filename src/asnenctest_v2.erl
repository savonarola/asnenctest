-module(asnenctest_v2).

-include("../gen_src/TestV2.hrl").

-export([encode/3, decode/1]).

encode(N1, N2, N3) ->
  'TestV2':encode('Test', #'Test'{v1Field = N1, v2Field1 = N2, v2Field2 = N3}).

decode(Test) ->
  'TestV2':decode('Test', Test).

