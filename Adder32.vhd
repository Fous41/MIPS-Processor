library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity Adder32 is Port ( 
          A : in STD_LOGIC_VECTOR (31 downto 0);
          B : in STD_LOGIC_VECTOR (31 downto 0);
          C : out STD_LOGIC_VECTOR (31 downto 0));
end Adder32;

architecture model of Adder32 is
begin
  C <= std_logic_vector(signed(A) + signed(B));
end model;