fun twice(n): n + 100 end

two = 2

fun double(n):
  twice(n)
where:
  double(1) is 2
  double(two) is 4
  twice(0) is 100
end

print("in no slice")
