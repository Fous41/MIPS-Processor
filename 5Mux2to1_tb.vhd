library ieee;
use ieee.std_logic_1164.all;

entity Mux5_2to1_tb is
end Mux5_2to1_tb;

architecture testbench of Mux5_2to1_tb is
  component Mux5_2to1 port(
              MUXin1 : in std_logic_vector(4 downto 0);
              MUXin2 : in std_logic_vector(4 downto 0);
              MUXout : out std_logic_vector(4 downto 0);
              sel    : in std_logic);
  end component;

signal s_MUXin1, s_MUXin2, s_MUXout : STD_LOGIC_VECTOR(4 downto 0);
signal s_sel : STD_LOGIC;

begin
  UUT: Mux5_2to1 port map(MUXin1=>s_MUXin1, MUXin2=>s_MUXin2, MUXout=>s_MUXout, sel=>s_sel);
  process
    begin
      s_MUXin1<="11100"; s_MUXin2<="01010"; s_sel<='1'; wait for 20 ps;
      s_MUXin1<="11100"; s_MUXin2<="01011"; s_sel<='0'; wait for 20 ps;
  end process;
end testbench;



