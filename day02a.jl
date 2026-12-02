const pattern = Dict(zip("roygbv", 0:5)); # dictionary mapping characters to positions modulo 6

let program = readline() # local scope, global has weird shadowing like in python
  pos = 0;
  for cmd in program
    goal = pattern[cmd];
    step = 6 - ((6 - (goal - pos)) % 6); # go 6 if modulo 6 is zero
    pos += step;
  end

  println(pos);
end
