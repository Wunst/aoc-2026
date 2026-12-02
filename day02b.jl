const pattern = Dict(zip("roygbv", 0:5)); # dictionary mapping characters to positions modulo 6

# First idea: just put all r's first (n*6), then all v's (5+(n-1)*6), then all b's (5+(n-1)*6)...
const order = Dict(reverse.(enumerate("rvbgyo")));
let program = readline()
  program = collect(program);
  sort!(program, by=cmd->order[cmd]);

  pos = 0;
  for cmd in program
    goal = pattern[cmd];
    step = 6 - ((6 - (goal - pos)) % 6); # go 6 if modulo 6 is zero
    pos += step;
  end

  println(pos);
end

# ok that seems to work. I'd have thought it to be more complicated. Especially since the input doesn't contain all letters (no g)
