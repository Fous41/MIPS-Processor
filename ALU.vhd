library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU is port(
            in1    : in std_logic_vector(31 downto 0);
            in2    : in std_logic_vector(31 downto 0);
            op     : in std_logic_vector(3 downto 0);
            outALU : out std_logic_vector(31 downto 0);
            Zero   : out std_logic
);
end ALU;

-- op maps
-- 0000 NOP
-- 0010 add/addi
-- 0110 sub
-- 1011 bne
architecture model of ALU is
begin
  with op select
    outALU <=
      std_logic_vector(signed(in1) + signed(in2)) when "0010",
      std_logic_vector(signed(in1) - signed(in2)) when "0110",
      (others => '0') when others;
    
    Zero <= '1' when ((in1/=in2) and (op="1011")) else '0';
end model;
