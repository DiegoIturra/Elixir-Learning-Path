#Print
IO.puts("Hello world")

#Types
string = "This is a string variable"
IO.puts(string)

integer = 20
float = 1.9
boolean = true

IO.puts(integer)
IO.puts(float)
IO.puts(boolean)

list = [1, 2, 3, 5]

for n <- list do
  IO.puts(n)
end

tuple = { :valentina , :beatriz, :camila, :alejandro }
tuple = Tuple.insert_at(tuple, 4, :kasandra)
list_tuple = Tuple.to_list(tuple)

for name <- list_tuple do
  IO.puts(name)
end


# Conditionals (IF)
name = "Diego"

if name == "Diego" do
  IO.puts "The name is Diego"
else
  IO.puts "The name is not Diego"
end

#Conditionals (CASE)
