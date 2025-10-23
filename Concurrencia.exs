defmodule Concurrencia do

  def main do
    matriz = [
      [1, 2, 3],
      [4, 5, 6],
      [7, 8, 9]
    ]

    t1 = Task.async(fn -> abajo_diagonal(matriz, 0, 0, 0) end)
    t2 = Task.async(fn -> promedio_elementos_arriba_diagonal(matriz) end)


    a = Task.await(t1)
    b = Task.await(t2)


    c = obtener_c(a, b)

    mostrar_mensaje(c)
  end


  def abajo_diagonal(matriz, i, j, suma) do
    n = length(matriz)
    cond do
      i == n -> suma
      j == n -> abajo_diagonal(matriz, i + 1, 0, suma)
      j < i ->
        valor = Enum.at(Enum.at(matriz, i), j)
        abajo_diagonal(matriz, i, j + 1, suma + valor)
      true ->
        abajo_diagonal(matriz, i, j + 1, suma)
    end
  end


  def promedio_elementos_arriba_diagonal(matriz) do
  n = length(matriz)
  {suma, contador} = recorrer_matriz(matriz, 0, 0, 0, 0, n)
  suma / contador
  end

  defp recorrer_matriz(matriz, i, j, suma, contador, n) do
    cond do
      i == n -> {suma, contador}
      j == n -> recorrer_matriz(matriz, i + 1, 0, suma, contador, n)
      j > i ->
        valor = Enum.at(Enum.at(matriz, i), j)
        recorrer_matriz(matriz, i, j + 1, suma + valor, contador + 1, n)
      true ->
       recorrer_matriz(matriz, i, j + 1, suma, contador, n)
    end
  end



  def obtener_c(a, b), do: a * b

  def mostrar_mensaje(c) do
    IO.puts("El valor de c = #{c}")
  end
end
Concurrencia.main()
