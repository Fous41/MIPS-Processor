library ieee;
use ieee.std_logic_1164.all;

entity MIPS_tb is
end MIPS_tb;

architecture testbench of MIPS_tb is
  component MIPS port(
          clk : in std_logic;
          rst : in std_logic);
  end component;

signal s_clk : std_logic := '0';
signal s_rst : std_logic := '0';

begin
 clk_process : process
  begin
    while true loop
      s_clk <= '0';
      wait for 2.5 ns;
      s_clk <= '1';
      wait for 2.5 ns;
    end loop;
  end process;
  
  rst_process : process
    begin
      s_rst <= '1';    
      wait for 4 ns; 
      s_rst <= '0';      
      wait;            
    end process;
  
    UUT: MIPS port map(clk=>s_clk, rst=>s_rst);
end testbench;