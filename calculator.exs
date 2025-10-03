defmodule Calculator do
  def sum(num1 , num2) do
    IO.puts num1 + num2
  end

  def substraction(num1, num2) do
    IO.puts num1 - num2
  end

  def division(num1, num2) do
    try do
      IO.puts num1 / num2
    rescue
      ArithmeticError -> IO.puts "Impossible divide a number by zero"
    end

  end

  def multiplication(num1, num2) do
    IO.puts num1 * num2
  end
end

defmodule Input do

  def get_integer(prompt) do
    input = IO.gets(prompt) |> String.trim()

    case Integer.parse(input) do
      {number, ""} -> number
      _ -> IO.puts("❌ You must enter a valid number")
           get_integer(prompt)
    end
  end

  def get_operation(prompt) do
    input = IO.gets(prompt) |> String.trim()

    case input do
      "+" -> input
      "-" -> input
      "/" -> input
      "*" -> input
      _ -> IO.puts "Operation not found"
            get_operation(prompt)
    end
  end
end

defmodule Menu do
  def forever do
    :timer.sleep(100)
    operation = Input.get_operation("Give the operation (+, -, *, /): ")
    first_number = Input.get_integer("Give the first number: ")
    second_number = Input.get_integer("Give the second number: ")

    case operation do
      "+" -> Calculator.sum(first_number, second_number)
      "-" -> Calculator.substraction(first_number, second_number)
      "/" -> Calculator.division(first_number, second_number)
      "*" -> Calculator.multiplication(first_number , second_number)
      _ -> IO.puts "Operation not found"
    end

    forever()
  end
end

Menu.forever()
