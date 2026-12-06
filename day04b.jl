function countinstructions(barcode)
  for len in 1:length(barcode)
    subs = collect(Iterators.partition(barcode, len));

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

println(countinstructions(join(readlines(), "")));
