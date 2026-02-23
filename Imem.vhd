library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity Imem is port(
                Addr : in STD_LOGIC_VECTOR(31 downto 0);
                C : out STD_LOGIC_VECTOR(31 downto 0)
  );
end Imem;

architecture model of Imem is
  type rom is array(0 to 15) of STD_LOGIC_VECTOR(31 downto 0);
  constant rom_s: rom:=(
          "00100000000000000000000000000000", --addi $0, $0, 0
          "00100000000001000000000000000000", --addi $4, $0, 0
          "00100000000000110000000000000001", --addi $3, $0, 1
          "00100000000001010000000000000011", --addi $5, $0, 3
          "10101100100000110000000000000000", --L1: sw $3, 0($4)
          "00100000011000110000000000000001", --addi $3, $3, 1
          "00100000100001000000000000000001", --addi $4, $4, 1
          "00100000101001011111111111111111", --addi $5, $5, -1
          "00010100101000001111111111111011", --bne $5,$0,L1 
            others => x"00000000");

begin
  C <= rom_s(to_integer(unsigned(Addr)));
end model;
