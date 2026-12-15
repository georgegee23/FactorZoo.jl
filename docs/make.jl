using FactorZoo
using Documenter

DocMeta.setdocmeta!(FactorZoo, :DocTestSetup, :(using FactorZoo, Dates, TimeSeries); recursive=true)

makedocs(;
    modules=[FactorZoo],
    authors="George Georgiev <georgegi86@gmail.com> and contributors",
    sitename="FactorZoo.jl",
    checkdocs=:exports,
    format=Documenter.HTML(;
        canonical="https://georgegee23.github.io/FactorZoo.jl",
        edit_link="master",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/georgegee23/FactorZoo.jl",
    devbranch="master",
)
