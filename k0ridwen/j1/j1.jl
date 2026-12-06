st = Dict{Int,Int}()

for line in eachline("input.txt")
	s = strip(line)
	if !isempty(s)
		x = parse(Int, s)
		st[x] = get(st, x, 0) + 1
	end
end

srt = [k for (k, v) in sort(collect(st); by = last)]

println(srt[end] * srt[end-1] * srt[end-2]) # solution partie 1
println(srt[1] * srt[2] * srt[3]) # solution partie 2
