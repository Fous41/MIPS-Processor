library ieee;
use ieee.std_logic_1164.all;

entity Imem_tb is
end Imem_tb;

architecture testbench of Imem_tb is
  component Imem port(
                Addr : in STD_LOGIC_VECTOR(31 downto 0);
                C : out STD_LOGIC_VECTOR(31 downto 0));
  end component;

signal s_Addr : STD_LOGIC_VECTOR(31 downto 0);
signal s_C : STD_LOGIC_VECTOR(31 downto 0);

begin
  UUT: Imem port map(Addr=>s_Addr, C=>s_C);
  process
    begin
      s_Addr<=x"00000004"; wait for 20 ps;
      
  end process;
end testbench;


