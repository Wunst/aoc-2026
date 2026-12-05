let input = readlines(); # list of strings
  grid = stack(collect.(input)); # matrix of char
  width, _height = grid.size
  trees = Tuple.(findall(grid .== '#')); 

  squares = 0;
  for (x, y) in trees
    for a in 1:max(width - x, width - y)
      if issubset([(x + a, y), (x, y + a), (x + a, y + a)], trees)
        squares += 1;
      end
    end
  end
  println(squares);
end
