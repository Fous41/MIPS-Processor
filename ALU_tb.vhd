library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU_tb is
end ALU_tb;

architecture testbench of ALU_tb is
  component ALU port(
            in1    : in std_logic_vector(31 downto 0);
            in2    : in std_logic_vector(31 downto 0);
            op     : in std_logic_vector(3 downto 0);
            outALU : out std_logic_vector(31 downto 0);
            Zero   : out std_logic); 
  end component;

signal s_in1, s_in2, s_outALU : std_logic_vector(31 downto 0);
signal s_op : std_logic_vector(3 downto 0);
signal s_Zero : std_logic;
begin
  UUT: ALU port map(in1=>s_in1, in2=>s_in2, outALU=>s_outALU, op=>s_op, Zero=>s_Zero);
  process
    begin
      s_op<="0010"; s_in1<=std_logic_vector(to_signed(7, 32)); s_in2<=std_logic_vector(to_signed(-3, 32)); wait for 20 ps;
      s_in1<=std_logic_vector(to_signed(6, 32)); s_in2<=std_logic_vector(to_signed(-6, 32)); wait for 20 ps;
      s_op<="0110"; s_in1<=std_logic_vector(to_signed(5, 32)); s_in2<=std_logic_vector(to_signed(8, 32)); wait for 20 ps;      
  end process;
end testbench;