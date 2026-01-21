### A Pluto.jl notebook ###
# v0.20.21

using Markdown
using InteractiveUtils

# ╔═╡ 2f1795d0-f665-11f0-98d7-11d7da743858
begin
	using PlutoUI
	using InteractiveUtils
	using LinearAlgebra
	using AbstractTrees
	using BenchmarkTools
	using StaticArrays
end 

# ╔═╡ 0db565bf-e291-440f-8f3c-3db8f3c2c65b
typeof(pi)

# ╔═╡ 41237b76-e768-4c8c-aac9-7aaba4547608
typeof(1)

# ╔═╡ 885e662e-bb17-4c19-802e-b651b6673f02
typeof(1.0)

# ╔═╡ 40244e01-b2bb-4b3e-8861-3717d7970bc2
typeof(Float64[1,2,3])

# ╔═╡ 7e172e01-e2ba-4c1d-860d-12d7961394aa
typeof(rand(2,3))

# ╔═╡ 37ba8635-62fb-4bd8-b2ad-8b26edd31edc
typeof(10)

# ╔═╡ cf35631a-954e-460a-9bc8-d10b9e2a2ddb
typeof(10.0)

# ╔═╡ 18480fe4-f5da-48d2-bb0b-3d16b7a4646d
typeof(10.0+10.0im)

# ╔═╡ 4d2cb967-c7a7-4db0-aedf-919af73a1935
typeof("georgia")

# ╔═╡ 31b201ad-a8ff-4dbd-9ddf-e6cc706c8d7a
typeof([1.0,2.0,3.0])

# ╔═╡ 1dc28301-bbef-4a0d-8e83-54524b38acd8
typeof(pi)

# ╔═╡ a216b2bc-fe83-48dd-b3f2-61ae16dd9956
typeof(Float64[1.0,2.0,3.0])

# ╔═╡ 92a7cac7-8ba5-4a7c-a66b-30597d563558
typeof(rand(3,5))

# ╔═╡ 5ac2d4c8-9ec6-4b39-930e-ab3a6a01657d
mutable struct Chris
	r::Float64
	g::Float64
	b::Float64
end

# ╔═╡ 4e8f1041-f78d-4992-908e-66a8bd47fdfd
b=Chris(1.0, 0.2, 0.5)

# ╔═╡ 895922b9-d202-4209-ab73-06c735c056a3
b.r=5

# ╔═╡ 547c1270-0d2e-4fe5-8d69-c0dfcbb825b2
md"""
##Functions, Methods and Multiple Dispatch
---

- functions can have different variations of their implementation depending on the types of parameters passed to them
- These variants are called __methods__
- All methods of a function 'f' can be listed calling 'methods(f)'
- The act of figuring out which method of a fumction to call depending on the type of the parameters is called __multiple dispatch__
"""

# ╔═╡ 567ab70e-7639-4d65-bf77-cb602a1e2849
f(x,y) = sqrt(x^2 + y^2)

# ╔═╡ aa2e0f21-9bae-4cba-8a3c-3bc32237779f
A=f(3,4)

# ╔═╡ 093e5794-9e9f-4f25-b105-8cf788fa4f31
test_dispatchss(x) = "general cas: $(typeof(x)), x = x"

# ╔═╡ b5b14b3f-145a-4ce0-ac84-062f8399b18e
test_dispatchss(11)

# ╔═╡ 353e86d0-31e6-449c-872a-59a173c63b1c
typeof(11)

# ╔═╡ 66333440-144c-432d-87aa-18a840b65ee5
"general cas: typeof(11), x = 11"

# ╔═╡ 0c40d25b-f297-4a17-929c-3d94c13a99c9
"general cas: $(typeof(11)), x = $(11)"

# ╔═╡ 8f1aa9aa-2053-4c4b-8eda-c144f8dce9a6
test_dispatch(x) = "general cas: $(typeof(x)), x = $(x)"

# ╔═╡ ea2f310e-1552-4655-b89d-efd05d099c1d
test_dispatch(x::Float64) = "special case Float64, x = $(x)"

# ╔═╡ cf1fa981-7100-49cb-a404-855c46031b99
test_dispatch(x::AbstractFloat) = "special case Float, x = $(x)"

# ╔═╡ 01e6fbc5-1558-48b3-8596-15988a9b778a
test_dispatch(x::Int64) = "special case Int64, x = $(x)"

# ╔═╡ c317521f-9d22-4e9d-b646-35b827a28ce8
test_dispatch(3)

# ╔═╡ 0b774683-3bc5-406c-806e-040a523ba372
test_dispatch(false)

# ╔═╡ 7489c9e6-f3a4-4b23-8f81-1bd1928a9337
test_dispatch(pi)

# ╔═╡ c713d7f7-829f-460b-84ff-c5d8f25c86b8
subtypes(AbstractFloat)

# ╔═╡ 35d59654-a7a9-499c-9684-5fc41eb5f1de
subtypes(Float64)

# ╔═╡ 95ac9e44-772b-4b8b-93a1-a6e8ea37ffa8
supertype(Float64)

# ╔═╡ 1880da08-19b2-4ca9-ad44-5d7b9c0f2471
supertype(AbstractFloat)

# ╔═╡ 6f1719d9-5a2c-42b7-886b-61db068ca80e
supertype(Real)

# ╔═╡ db2ed37d-fff2-4f57-850c-20abd48efe96
supertype(Number)

# ╔═╡ b8974130-fabe-4794-a98d-18f0e4dd88bf
supertype(Any)

# ╔═╡ a0073e67-6c52-44de-8a9c-940c44999894
AbstractTrees.children(x::Type) = subtypes(x)

# ╔═╡ 8145c1c7-b731-4c1b-9070-b06611210d2b


# ╔═╡ 3d884437-53e0-40d7-b403-35a229655990
AbstractTrees.print_tree(Number)

# ╔═╡ 1afbfcc5-5ffa-45c2-9363-526e1827022a
Float64<: Number

# ╔═╡ 4bfe59bb-8698-4263-bff8-89caa23cfa7b
isa(3, Float64)

# ╔═╡ fed86baf-84a6-48c9-aea5-90349e0a12d8
g(x,y) = x+y

# ╔═╡ 643c3435-2e61-4aed-8616-abeb84aae5ca
g(2.0, 3.0)

# ╔═╡ 5c4f9736-190b-4ecb-b7a2-77bae73bcbcc
@code_lowered g(2,3)

# ╔═╡ d83282e3-e460-4359-9671-0db9e8ee0c8b
@code_lowered g(2.0,3.0)

# ╔═╡ 51d3fe77-7c3d-48aa-8eca-629d7da7b8d4
@code_warntype g(2,3)

# ╔═╡ 60a5a603-bb8c-4dd5-add2-be7fa0ba529d
@code_warntype g(2.0,3)

# ╔═╡ eb695a7c-9cf4-402a-be0c-fcf5b99cc7ff
@code_llvm g(2,3)

# ╔═╡ c19459a2-b6af-40c0-91f5-ffcab43704d8
@code_native g(2,3)

# ╔═╡ c6bc5f4e-b282-4159-b159-0518c4f9601c
ff(n1,n2)= mapreduce(x->norm(x,2),+,[rand(n1) for i=1:n2])

# ╔═╡ 76d45a7c-e6cc-4bec-b9c0-4ccbfbb53fd5
f(1000,1000)

# ╔═╡ fca5a02f-9ef5-41ea-9bc3-245688e48c7c
function f_loop(n1, n2)
	total = 0.0
	for i in 1:n2
		v = rand(n1)
		total += norm(v, 2)
	end
	return total
end

# ╔═╡ 07d30a00-26bd-4987-a20f-bc8c3a41f906
@elapsed f_loop(1000,1000)

# ╔═╡ b759b836-ac1d-4f3e-b597-36afc3780db3
@elapsed ff(1000,1000)

# ╔═╡ dd281c17-8a85-406b-9a42-50305ae61aa6
@benchmark ff(1000,1000)

# ╔═╡ b8ad0eb8-bc83-493f-b0e3-99ac15e514fc
@benchmark f_loop(1000, 1000)

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
AbstractTrees = "1520ce14-60c1-5f80-bbc7-55ef81b5835c"
BenchmarkTools = "6e4b80f9-dd63-53aa-95a3-0cdb28fa8baf"
InteractiveUtils = "b77e0a4c-d291-57a0-90e8-8db25a27a240"
LinearAlgebra = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
PlutoUI = "7f904dfe-b85e-4ff6-b463-dae2292396a8"
StaticArrays = "90137ffa-7385-5640-81b9-e52037218182"

[compat]
AbstractTrees = "~0.4.5"
BenchmarkTools = "~1.6.3"
PlutoUI = "~0.7.78"
StaticArrays = "~1.9.16"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.12.4"
manifest_format = "2.0"
project_hash = "6df6e4cd1099c2c36a70113a462d44d0fe0f5f78"

[[deps.AbstractPlutoDingetjes]]
deps = ["Pkg"]
git-tree-sha1 = "6e1d2a35f2f90a4bc7c2ed98079b2ba09c35b83a"
uuid = "6e696c72-6542-2067-7265-42206c756150"
version = "1.3.2"

[[deps.AbstractTrees]]
git-tree-sha1 = "2d9c9a55f9c93e8887ad391fbae72f8ef55e1177"
uuid = "1520ce14-60c1-5f80-bbc7-55ef81b5835c"
version = "0.4.5"

[[deps.ArgTools]]
uuid = "0dad84c5-d112-42e6-8d28-ef12dabb789f"
version = "1.1.2"

[[deps.Artifacts]]
uuid = "56f22d72-fd6d-98f1-02f0-08ddc0907c33"
version = "1.11.0"

[[deps.Base64]]
uuid = "2a0f44e3-6c83-55bd-87e4-b1978d98bd5f"
version = "1.11.0"

[[deps.BenchmarkTools]]
deps = ["Compat", "JSON", "Logging", "Printf", "Profile", "Statistics", "UUIDs"]
git-tree-sha1 = "7fecfb1123b8d0232218e2da0c213004ff15358d"
uuid = "6e4b80f9-dd63-53aa-95a3-0cdb28fa8baf"
version = "1.6.3"

[[deps.ColorTypes]]
deps = ["FixedPointNumbers", "Random"]
git-tree-sha1 = "67e11ee83a43eb71ddc950302c53bf33f0690dfe"
uuid = "3da002f7-5984-5a60-b8a6-cbb66c0b333f"
version = "0.12.1"
weakdeps = ["StyledStrings"]

    [deps.ColorTypes.extensions]
    StyledStringsExt = "StyledStrings"

[[deps.Compat]]
deps = ["TOML", "UUIDs"]
git-tree-sha1 = "9d8a54ce4b17aa5bdce0ea5c34bc5e7c340d16ad"
uuid = "34da2185-b29b-5c13-b0c7-acf172513d20"
version = "4.18.1"
weakdeps = ["Dates", "LinearAlgebra"]

    [deps.Compat.extensions]
    CompatLinearAlgebraExt = "LinearAlgebra"

[[deps.CompilerSupportLibraries_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "e66e0078-7015-5450-92f7-15fbd957f2ae"
version = "1.3.0+1"

[[deps.Dates]]
deps = ["Printf"]
uuid = "ade2ca70-3891-5945-98fb-dc099432e06a"
version = "1.11.0"

[[deps.Downloads]]
deps = ["ArgTools", "FileWatching", "LibCURL", "NetworkOptions"]
uuid = "f43a241f-c20a-4ad4-852c-f6b1247861c6"
version = "1.7.0"

[[deps.FileWatching]]
uuid = "7b1f6079-737a-58dc-b8bc-7a2ca5c1b5ee"
version = "1.11.0"

[[deps.FixedPointNumbers]]
deps = ["Statistics"]
git-tree-sha1 = "05882d6995ae5c12bb5f36dd2ed3f61c98cbb172"
uuid = "53c48c17-4a7d-5ca2-90c5-79b7896eea93"
version = "0.8.5"

[[deps.Hyperscript]]
deps = ["Test"]
git-tree-sha1 = "179267cfa5e712760cd43dcae385d7ea90cc25a4"
uuid = "47d2ed2b-36de-50cf-bf87-49c2cf4b8b91"
version = "0.0.5"

[[deps.HypertextLiteral]]
deps = ["Tricks"]
git-tree-sha1 = "7134810b1afce04bbc1045ca1985fbe81ce17653"
uuid = "ac1192a8-f4b3-4bfe-ba22-af5b92cd3ab2"
version = "0.9.5"

[[deps.IOCapture]]
deps = ["Logging", "Random"]
git-tree-sha1 = "0ee181ec08df7d7c911901ea38baf16f755114dc"
uuid = "b5f81e59-6552-4d32-b1f0-c071b021bf89"
version = "1.0.0"

[[deps.InteractiveUtils]]
deps = ["Markdown"]
uuid = "b77e0a4c-d291-57a0-90e8-8db25a27a240"
version = "1.11.0"

[[deps.JSON]]
deps = ["Dates", "Logging", "Parsers", "PrecompileTools", "StructUtils", "UUIDs", "Unicode"]
git-tree-sha1 = "b3ad4a0255688dcb895a52fafbaae3023b588a90"
uuid = "682c06a0-de6a-54ab-a142-c8b1cf79cde6"
version = "1.4.0"

    [deps.JSON.extensions]
    JSONArrowExt = ["ArrowTypes"]

    [deps.JSON.weakdeps]
    ArrowTypes = "31f734f8-188a-4ce0-8406-c8a06bd891cd"

[[deps.JuliaSyntaxHighlighting]]
deps = ["StyledStrings"]
uuid = "ac6e5ff7-fb65-4e79-a425-ec3bc9c03011"
version = "1.12.0"

[[deps.LibCURL]]
deps = ["LibCURL_jll", "MozillaCACerts_jll"]
uuid = "b27032c2-a3e7-50c8-80cd-2d36dbcbfd21"
version = "0.6.4"

[[deps.LibCURL_jll]]
deps = ["Artifacts", "LibSSH2_jll", "Libdl", "OpenSSL_jll", "Zlib_jll", "nghttp2_jll"]
uuid = "deac9b47-8bc7-5906-a0fe-35ac56dc84c0"
version = "8.15.0+0"

[[deps.LibGit2]]
deps = ["LibGit2_jll", "NetworkOptions", "Printf", "SHA"]
uuid = "76f85450-5226-5b5a-8eaa-529ad045b433"
version = "1.11.0"

[[deps.LibGit2_jll]]
deps = ["Artifacts", "LibSSH2_jll", "Libdl", "OpenSSL_jll"]
uuid = "e37daf67-58a4-590a-8e99-b0245dd2ffc5"
version = "1.9.0+0"

[[deps.LibSSH2_jll]]
deps = ["Artifacts", "Libdl", "OpenSSL_jll"]
uuid = "29816b5a-b9ab-546f-933c-edad1886dfa8"
version = "1.11.3+1"

[[deps.Libdl]]
uuid = "8f399da3-3557-5675-b5ff-fb832c97cbdb"
version = "1.11.0"

[[deps.LinearAlgebra]]
deps = ["Libdl", "OpenBLAS_jll", "libblastrampoline_jll"]
uuid = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
version = "1.12.0"

[[deps.Logging]]
uuid = "56ddb016-857b-54e1-b83d-db4d58db5568"
version = "1.11.0"

[[deps.MIMEs]]
git-tree-sha1 = "c64d943587f7187e751162b3b84445bbbd79f691"
uuid = "6c6e2e6c-3030-632d-7369-2d6c69616d65"
version = "1.1.0"

[[deps.Markdown]]
deps = ["Base64", "JuliaSyntaxHighlighting", "StyledStrings"]
uuid = "d6f4376e-aef5-505a-96c1-9c027394607a"
version = "1.11.0"

[[deps.MozillaCACerts_jll]]
uuid = "14a3606d-f60d-562e-9121-12d972cd8159"
version = "2025.11.4"

[[deps.NetworkOptions]]
uuid = "ca575930-c2e3-43a9-ace4-1e988b2c1908"
version = "1.3.0"

[[deps.OpenBLAS_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "4536629a-c528-5b80-bd46-f80d51c5b363"
version = "0.3.29+0"

[[deps.OpenSSL_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "458c3c95-2e84-50aa-8efc-19380b2a3a95"
version = "3.5.4+0"

[[deps.Parsers]]
deps = ["Dates", "PrecompileTools", "UUIDs"]
git-tree-sha1 = "7d2f8f21da5db6a806faf7b9b292296da42b2810"
uuid = "69de0a69-1ddd-5017-9359-2bf0b02dc9f0"
version = "2.8.3"

[[deps.Pkg]]
deps = ["Artifacts", "Dates", "Downloads", "FileWatching", "LibGit2", "Libdl", "Logging", "Markdown", "Printf", "Random", "SHA", "TOML", "Tar", "UUIDs", "p7zip_jll"]
uuid = "44cfe95a-1eb2-52ea-b672-e2afdf69b78f"
version = "1.12.1"

    [deps.Pkg.extensions]
    REPLExt = "REPL"

    [deps.Pkg.weakdeps]
    REPL = "3fa0cd96-eef1-5676-8a61-b3b8758bbffb"

[[deps.PlutoUI]]
deps = ["AbstractPlutoDingetjes", "Base64", "ColorTypes", "Dates", "Downloads", "FixedPointNumbers", "Hyperscript", "HypertextLiteral", "IOCapture", "InteractiveUtils", "Logging", "MIMEs", "Markdown", "Random", "Reexport", "URIs", "UUIDs"]
git-tree-sha1 = "6122f9423393a2294e26a4efdf44960c5f8acb70"
uuid = "7f904dfe-b85e-4ff6-b463-dae2292396a8"
version = "0.7.78"

[[deps.PrecompileTools]]
deps = ["Preferences"]
git-tree-sha1 = "07a921781cab75691315adc645096ed5e370cb77"
uuid = "aea7be01-6a6a-4083-8856-8a6e6704d82a"
version = "1.3.3"

[[deps.Preferences]]
deps = ["TOML"]
git-tree-sha1 = "522f093a29b31a93e34eaea17ba055d850edea28"
uuid = "21216c6a-2e73-6563-6e65-726566657250"
version = "1.5.1"

[[deps.Printf]]
deps = ["Unicode"]
uuid = "de0858da-6303-5e67-8744-51eddeeeb8d7"
version = "1.11.0"

[[deps.Profile]]
deps = ["StyledStrings"]
uuid = "9abbd945-dff8-562f-b5e8-e1ebf5ef1b79"
version = "1.11.0"

[[deps.Random]]
deps = ["SHA"]
uuid = "9a3f8284-a2c9-5f02-9a11-845980a1fd5c"
version = "1.11.0"

[[deps.Reexport]]
git-tree-sha1 = "45e428421666073eab6f2da5c9d310d99bb12f9b"
uuid = "189a3867-3050-52da-a836-e630ba90ab69"
version = "1.2.2"

[[deps.SHA]]
uuid = "ea8e919c-243c-51af-8825-aaa63cd721ce"
version = "0.7.0"

[[deps.Serialization]]
uuid = "9e88b42a-f829-5b0c-bbe9-9e923198166b"
version = "1.11.0"

[[deps.StaticArrays]]
deps = ["LinearAlgebra", "PrecompileTools", "Random", "StaticArraysCore"]
git-tree-sha1 = "eee1b9ad8b29ef0d936e3ec9838c7ec089620308"
uuid = "90137ffa-7385-5640-81b9-e52037218182"
version = "1.9.16"

    [deps.StaticArrays.extensions]
    StaticArraysChainRulesCoreExt = "ChainRulesCore"
    StaticArraysStatisticsExt = "Statistics"

    [deps.StaticArrays.weakdeps]
    ChainRulesCore = "d360d2e6-b24c-11e9-a2a3-2a2ae2dbcce4"
    Statistics = "10745b16-79ce-11e8-11f9-7d13ad32a3b2"

[[deps.StaticArraysCore]]
git-tree-sha1 = "6ab403037779dae8c514bad259f32a447262455a"
uuid = "1e83bf80-4336-4d27-bf5d-d5a4f845583c"
version = "1.4.4"

[[deps.Statistics]]
deps = ["LinearAlgebra"]
git-tree-sha1 = "ae3bb1eb3bba077cd276bc5cfc337cc65c3075c0"
uuid = "10745b16-79ce-11e8-11f9-7d13ad32a3b2"
version = "1.11.1"

    [deps.Statistics.extensions]
    SparseArraysExt = ["SparseArrays"]

    [deps.Statistics.weakdeps]
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"

[[deps.StructUtils]]
deps = ["Dates", "UUIDs"]
git-tree-sha1 = "9297459be9e338e546f5c4bedb59b3b5674da7f1"
uuid = "ec057cc2-7a8d-4b58-b3b3-92acb9f63b42"
version = "2.6.2"

    [deps.StructUtils.extensions]
    StructUtilsMeasurementsExt = ["Measurements"]
    StructUtilsTablesExt = ["Tables"]

    [deps.StructUtils.weakdeps]
    Measurements = "eff96d63-e80a-5855-80a2-b1b0885c5ab7"
    Tables = "bd369af6-aec1-5ad0-b16a-f7cc5008161c"

[[deps.StyledStrings]]
uuid = "f489334b-da3d-4c2e-b8f0-e476e12c162b"
version = "1.11.0"

[[deps.TOML]]
deps = ["Dates"]
uuid = "fa267f1f-6049-4f14-aa54-33bafae1ed76"
version = "1.0.3"

[[deps.Tar]]
deps = ["ArgTools", "SHA"]
uuid = "a4e569a6-e804-4fa4-b0f3-eef7a1d5b13e"
version = "1.10.0"

[[deps.Test]]
deps = ["InteractiveUtils", "Logging", "Random", "Serialization"]
uuid = "8dfed614-e22c-5e08-85e1-65c5234f0b40"
version = "1.11.0"

[[deps.Tricks]]
git-tree-sha1 = "311349fd1c93a31f783f977a71e8b062a57d4101"
uuid = "410a4b4d-49e4-4fbc-ab6d-cb71b17b3775"
version = "0.1.13"

[[deps.URIs]]
git-tree-sha1 = "bef26fb046d031353ef97a82e3fdb6afe7f21b1a"
uuid = "5c2747f8-b7ea-4ff2-ba2e-563bfd36b1d4"
version = "1.6.1"

[[deps.UUIDs]]
deps = ["Random", "SHA"]
uuid = "cf7118a7-6976-5b1a-9a39-7adc72f591a4"
version = "1.11.0"

[[deps.Unicode]]
uuid = "4ec0a83e-493e-50e2-b9ac-8f72acf5a8f5"
version = "1.11.0"

[[deps.Zlib_jll]]
deps = ["Libdl"]
uuid = "83775a58-1f1d-513f-b197-d71354ab007a"
version = "1.3.1+2"

[[deps.libblastrampoline_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "8e850b90-86db-534c-a0d3-1478176c7d93"
version = "5.15.0+0"

[[deps.nghttp2_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "8e850ede-7688-5339-a07c-302acd2aaf8d"
version = "1.64.0+1"

[[deps.p7zip_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "3f19e933-33d8-53b3-aaab-bd5110c3b7a0"
version = "17.7.0+0"
"""

# ╔═╡ Cell order:
# ╠═2f1795d0-f665-11f0-98d7-11d7da743858
# ╠═0db565bf-e291-440f-8f3c-3db8f3c2c65b
# ╠═41237b76-e768-4c8c-aac9-7aaba4547608
# ╠═885e662e-bb17-4c19-802e-b651b6673f02
# ╠═40244e01-b2bb-4b3e-8861-3717d7970bc2
# ╠═7e172e01-e2ba-4c1d-860d-12d7961394aa
# ╠═37ba8635-62fb-4bd8-b2ad-8b26edd31edc
# ╠═cf35631a-954e-460a-9bc8-d10b9e2a2ddb
# ╠═18480fe4-f5da-48d2-bb0b-3d16b7a4646d
# ╠═4d2cb967-c7a7-4db0-aedf-919af73a1935
# ╠═31b201ad-a8ff-4dbd-9ddf-e6cc706c8d7a
# ╠═1dc28301-bbef-4a0d-8e83-54524b38acd8
# ╠═a216b2bc-fe83-48dd-b3f2-61ae16dd9956
# ╠═92a7cac7-8ba5-4a7c-a66b-30597d563558
# ╠═5ac2d4c8-9ec6-4b39-930e-ab3a6a01657d
# ╠═4e8f1041-f78d-4992-908e-66a8bd47fdfd
# ╠═895922b9-d202-4209-ab73-06c735c056a3
# ╠═547c1270-0d2e-4fe5-8d69-c0dfcbb825b2
# ╠═567ab70e-7639-4d65-bf77-cb602a1e2849
# ╠═aa2e0f21-9bae-4cba-8a3c-3bc32237779f
# ╠═093e5794-9e9f-4f25-b105-8cf788fa4f31
# ╠═b5b14b3f-145a-4ce0-ac84-062f8399b18e
# ╠═353e86d0-31e6-449c-872a-59a173c63b1c
# ╠═66333440-144c-432d-87aa-18a840b65ee5
# ╠═0c40d25b-f297-4a17-929c-3d94c13a99c9
# ╠═8f1aa9aa-2053-4c4b-8eda-c144f8dce9a6
# ╠═ea2f310e-1552-4655-b89d-efd05d099c1d
# ╠═cf1fa981-7100-49cb-a404-855c46031b99
# ╠═01e6fbc5-1558-48b3-8596-15988a9b778a
# ╠═c317521f-9d22-4e9d-b646-35b827a28ce8
# ╠═0b774683-3bc5-406c-806e-040a523ba372
# ╠═7489c9e6-f3a4-4b23-8f81-1bd1928a9337
# ╠═c713d7f7-829f-460b-84ff-c5d8f25c86b8
# ╠═35d59654-a7a9-499c-9684-5fc41eb5f1de
# ╠═95ac9e44-772b-4b8b-93a1-a6e8ea37ffa8
# ╠═1880da08-19b2-4ca9-ad44-5d7b9c0f2471
# ╠═6f1719d9-5a2c-42b7-886b-61db068ca80e
# ╠═db2ed37d-fff2-4f57-850c-20abd48efe96
# ╠═b8974130-fabe-4794-a98d-18f0e4dd88bf
# ╠═a0073e67-6c52-44de-8a9c-940c44999894
# ╠═8145c1c7-b731-4c1b-9070-b06611210d2b
# ╠═3d884437-53e0-40d7-b403-35a229655990
# ╠═1afbfcc5-5ffa-45c2-9363-526e1827022a
# ╠═4bfe59bb-8698-4263-bff8-89caa23cfa7b
# ╠═fed86baf-84a6-48c9-aea5-90349e0a12d8
# ╠═643c3435-2e61-4aed-8616-abeb84aae5ca
# ╠═5c4f9736-190b-4ecb-b7a2-77bae73bcbcc
# ╠═d83282e3-e460-4359-9671-0db9e8ee0c8b
# ╠═51d3fe77-7c3d-48aa-8eca-629d7da7b8d4
# ╠═60a5a603-bb8c-4dd5-add2-be7fa0ba529d
# ╠═eb695a7c-9cf4-402a-be0c-fcf5b99cc7ff
# ╠═c19459a2-b6af-40c0-91f5-ffcab43704d8
# ╠═c6bc5f4e-b282-4159-b159-0518c4f9601c
# ╠═76d45a7c-e6cc-4bec-b9c0-4ccbfbb53fd5
# ╠═fca5a02f-9ef5-41ea-9bc3-245688e48c7c
# ╠═07d30a00-26bd-4987-a20f-bc8c3a41f906
# ╠═b759b836-ac1d-4f3e-b597-36afc3780db3
# ╠═dd281c17-8a85-406b-9a42-50305ae61aa6
# ╠═b8ad0eb8-bc83-493f-b0e3-99ac15e514fc
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
