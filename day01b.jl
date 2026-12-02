using StatsBase

ids = map(line -> parse(Int, line), readlines());
counts = collect(pairs(countmap(ids)));
sort!(counts, by=last);
a, b, c = first.(counts[1:3]);
println(a * b * c);
