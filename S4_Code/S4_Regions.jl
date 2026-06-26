using HypersurfaceRegions

@var x y

file_path = joinpath(@__DIR__, "julia_s4_polynomials.csv")
lines = readlines(file_path)

poly_strings = [split(line, ",")[1] for line in lines if !isempty(strip(line))]
polynomials = [eval(Meta.parse(p)) for p in poly_strings]

println(polynomials)

res = regions(polynomials)
nres = nregions(res)

cleaned_patterns = [join([x > 0 ? "+" : "-" for x in sign(region)]) for region in regions(res)]

output_path = joinpath(@__DIR__, "S4_sign_patterns.txt")

open(output_path,"w") do io
   println(io,cleaned_patterns)
end

println(nres)