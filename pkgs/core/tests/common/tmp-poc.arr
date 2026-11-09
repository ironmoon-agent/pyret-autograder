#|
  Copyright (C) 2025 ironmoon <me@ironmoon.dev>

  This file is part of pyret-autograder.

  pyret-autograder is free software: you can redistribute it and/or modify it
  under the terms of the GNU Lesser General Public License as published by the
  Free Software Foundation, either version 3 of the License, or (at your option)
  any later version.

  pyret-autograder is distributed in the hope that it will be useful, but
  WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
  FITNESS FOR A PARTICULAR PURPOSE. See the GNU Lesser General Public License
  for more details.

  You should have received a copy of the GNU Lesser General Public License
  with pyret-autograder. If not, see <http://www.gnu.org/licenses/>.
|#
import file("../meta/path-utils.arr") as P
import file("../../src/common/tmp-poc.arr") as AAAA
include either

fun scores(fun-name :: String) -> {Number; Number}:
  path = P.file("where-partial.arr")
  cases (Either) AAAA.tmp-run-with-alternate-impl(path, path, fun-name):
    | left(err) => raise(AAAA.tmp-fmt-ai-err(err))
    | right({passed; total; _; _}) => {passed; total}
  end
end

check "an alternate impl is scored by the function's own where block":
  scores("double") is {2; 3}
end
