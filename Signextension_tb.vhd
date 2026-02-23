library ieee;
use ieee.std_logic_1164.all;

entity Signextension_tb is
end Signextension_tb;

architecture testbench of Signextension_tb is
  component Signextension port(
          Instr_15to0 : in STD_LOGIC_VECTOR (15 downto 0);
        Sign_extended : out STD_LOGIC_VECTOR (31 downto 0));
  end component;

signal s_Instr_15to0 : STD_LOGIC_VECTOR(15 downto 0);
signal s_Sign_extended : STD_LOGIC_VECTOR (31 downto 0);

begin
  UUT: Signextension port map(Instr_15to0=>s_Instr_15to0, Sign_extended=>s_Sign_extended);
  process
    begin
      s_Instr_15to0<=x"FAAA";wait for 20 ps;
      s_Instr_15to0<=x"AFFF";wait for 20 ps;
      s_Instr_15to0<=x"5444";wait for 20 ps;
  end process;
end testbench;




