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

function getreachable(current, buttons, known=[])
  # Return the *new* numbers we can reach from this point
  for b in buttons
    next = b(current);
    if next in known || next >= 10000
      continue
    end

    push!(known, next);
    getreachable(next, buttons, known);
  end

  return known
end

let buttons = split(readline(), " ");
  buttons = parsebutton.(buttons);

  reachable = getreachable(0, buttons);
  println(sum(reachable));
end
