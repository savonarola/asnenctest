defmodule Asnenctest.MixProject do
  use Mix.Project

  def project do
    [
      app: :asnenctest,
      version: "0.1.0",
      compilers: [:elixir, :asn1, :erlang, :app],
      erlc_paths: ["gen_src", "src"],
      asn1_srcs: asn1_srcs(["TestV1.asn", "TestV2.asn"]),
      include_path: ["gen_src"],
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  defp asn1_srcs(srcs) do
    srcs
    |> Enum.map(fn src ->
      %{src: "asn.1/#{src}", compile_opts: [:per, :noobj, outdir: ~c"gen_src"]}
    end)
  end

  def application do
    [
    extra_applications: [:logger, :asn1]
    ]
  end

  defp deps do
    [
    ]
  end
end
