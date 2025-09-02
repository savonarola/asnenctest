defmodule AsnenctestTest do
  use ExUnit.Case
  doctest Asnenctest

  test "encode v2 and decode in v1 code" do
    ## V1 version code transparently decodes to V2 as V1
    {:ok, v2rec} = :asnenctest_v2.encode(1, 2, 3)
    {:ok, v1rec} = :asnenctest_v1.decode(v2rec)
    IO.inspect(v1rec, label: "unpacked as v1rec")
  end

  test "encode v1 and decode in v2 code" do
    {:ok, v1rec} = :asnenctest_v1.encode(1)
    ## V2 version should handle both v1 and v2 records
    case :asnenctest_v2.decode(v1rec) do
      {:ok, v2rec} ->
        IO.inspect(v2rec, label: "unpacked as v2rec")
      {:error, _err} ->
        {:ok, v1rec} = :asnenctest_v1.decode(v1rec)
        IO.inspect(v1rec, label: "unpacked as v1rec")
    end
  end
end
