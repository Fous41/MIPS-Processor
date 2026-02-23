library ieee;
use ieee.std_logic_1164.all;

entity PC_tb is
end PC_tb;

architecture testbench of PC_tb is
  component PC port(
            inPC : in std_logic_vector(31 downto 0);
           outPC : out std_logic_vector(31 downto 0);
             clk : in std_logic;
             rst : in std_logic);
  end component;

signal s_inPC, s_outPC : STD_LOGIC_VECTOR(31 downto 0);
signal s_clk, s_rst : STD_LOGIC;

begin
  UUT: PC port map(inPC=>s_inPC, outPC=>s_outPC, clk=>s_clk, rst=>s_rst);
  process
    begin
      s_rst<='1'; s_clk<='1'; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
      s_rst<='0'; s_clk<='1'; s_inPC<=x"AAAACCCC"; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
      s_clk<='1'; s_inPC<=x"FFFFBBBB"; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
  end process;
end testbench;

