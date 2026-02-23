library ieee;
use ieee.std_logic_1164.all;

entity Adder32_tb is
end Adder32_tb;

architecture testbench of Adder32_tb is
  component Adder32 port(
          A : in STD_LOGIC_VECTOR (31 downto 0);
          B : in STD_LOGIC_VECTOR (31 downto 0);
          C : out STD_LOGIC_VECTOR (31 downto 0));
  end component;

signal s_A, s_B, s_C : STD_LOGIC_VECTOR(31 downto 0);
begin
  UUT: Adder32 port map(A=>s_A, B=>s_B, C=>s_C);
  process
    begin
       s_A<=x"CCCCCCCC"; s_B<=x"BBBBBBBB"; wait for 20 ps;
       s_A<=x"BBBBBBBB"; s_B<=x"55555556"; wait for 20 ps;
  end process;
end testbench;