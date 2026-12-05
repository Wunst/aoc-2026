let input = readlines(); 
  grid = stack(collect.(input));
  width, height = grid.size
  trees = Tuple.(findall(grid .== '#')); 

  squares = 0;
  for (x, y) in trees
    # rotated squares: vector for first side (a, b)
    # then the four corners are (x, y) + (0,0), (a,b), (a-b,a+b), (-b,a)
    arange = 0:(width - x);
    brange = 0:(height - y);
    for a in arange, b in brange
      if (a, b) == (0, 0) 
        continue # trivial
      end

      corners = map(dxy -> dxy .+ (x, y), [(0, 0), (a, b), (a-b, a+b), (-b, a)]);
      if issubset(corners, trees)
        squares += 1;
      end
    end
  end
  println(squares);
end
