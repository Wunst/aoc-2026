function subsdigit(n::Int, dig0::Int, dig1::Int)::Int
  # XXX going over string may be inefficient
  s = string(n);
  s = replace(s, string(dig0)=>string(dig1));
  return parse(Int, s);
end

function subsoct(n::Int)::Int
  return parse(Int, string(n, base=8));
end

function parsebutton(s)
  m = match(r"^\[(.+)\]$", s);
  if m === nothing
    error("invalid format");
  end

  s, = m.captures;
  for (regex, fun) in [
                     (r"^(\d)$", (acc, digit) -> acc * 10 + digit),
                     (r"^\*(\d+)$", *),
                     (r"^/(\d+)$", ÷), # integer division
                     (r"^(\d)->(\d)$", subsdigit),
                     (r"^oct$", subsoct),
                     (r"^bksp$", acc -> acc ÷ 10),
                    ]
    m = match(regex, s);
    if m !== nothing
      parameters = [parse(Int, n) for n in m.captures];
      return acc -> fun(acc, parameters...);
    end
  end

  error("invalid button", s);
end

let buttons = split(readline(), " ");
  buttons = parsebutton.(buttons);

  numbers = [];
  for b1 in buttons
    acc = b1(0);
    push!(numbers, acc);
    for b2 in buttons
      acc2 = b2(acc);
      push!(numbers, acc2);
      for b3 in buttons
        push!(numbers, b3(acc2));
      end
    end
  end

  println(sum(unique(numbers)));
end
