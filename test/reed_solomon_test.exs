defmodule EQRCode.ReedSolomonTest do
  use ExUnit.Case
  doctest EQRCode.ReedSolomon

  describe "polynomial_division/3" do
    test "keeps all error correction codewords when a leading coefficient is zero" do
      gen_poly = EQRCode.ReedSolomon.generator_polynomial(7)

      # The generator divides itself without a remainder
      msg_poly = Enum.map(gen_poly, &EQRCode.GaloisField.to_i/1)

      assert EQRCode.ReedSolomon.polynomial_division(msg_poly, gen_poly, 8) ==
               List.duplicate(0, 7)
    end
  end
end
