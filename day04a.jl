function countinstructions(barcode)
  # task: find the largest period
  # idea: subdivide into 1, 2, 3... character strings and check if all match some set of instructions
  for len in 1:length(barcode)
    subs = collect(Iterators.partition(barcode, len));

    # start with empty pattern and gradually fill
    pattern = fill('?', len);
    matches = true;
    for sub in subs
      for (i, ch) in enumerate(sub)
        if pattern[i] == '?'
          pattern[i] = ch;
        elseif ch != '?' && pattern[i] != ch
          matches = false;
          break
        end
      end
    end

    if matches
      @debug String(pattern)
      return len
    end
  end

  # unreachable
end

let codes = readlines();
  instructions = sum(countinstructions.(codes));
  println(instructions);
end
