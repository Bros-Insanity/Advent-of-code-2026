function get_pos(c)
    c == 'r' && return 0
    c == 'o' && return 1
    c == 'y' && return 2
    c == 'g' && return 3
    c == 'b' && return 4
    c == 'd' && return 5
    return -1
end

content = read("input.txt", String)
file_size = length(content)

total = ((get_pos(content[1]) - get_pos('r')) % 6 + 6) % 6
for i in 2:file_size
    d = get_pos(content[i]) - get_pos(content[i-1])
    step = d != 0 ? ((d % 6) + 6) % 6 : 6
    global total += step
end

# p1
println(total)

# p2
println(file_size * 6 - 5)
