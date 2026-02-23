library ieee;
use ieee.std_logic_1164.all;

entity Leftshift_tb is
end Leftshift_tb;

architecture testbench of Leftshift_tb is
  component Leftshift port(
            Sin : in std_logic_vector(31 downto 0 );
            Sout : out std_logic_vector(31 downto 0 ));
  end component;

signal s_Sin, s_Sout : STD_LOGIC_VECTOR(31 downto 0);
begin
  UUT: Leftshift port map(Sin=>s_Sin, Sout=>s_Sout);
  process
    begin
      s_Sin<=x"0FFFFFFF"; wait for 20 ps;
  end process;
end testbench;