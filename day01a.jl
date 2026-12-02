using StatsBase

ids = map(line -> parse(Int, line), readlines());
counts = collect(pairs(countmap(ids)));
sort!(counts, by=last, rev=true); # last() gets the count for each entry as opposed to the ID
a, b, c = first.(counts[1:3]);
println(a * b * c);
