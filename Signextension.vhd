library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Signextension is Port ( 
          Instr_15to0 : in STD_LOGIC_VECTOR (15 downto 0);
        Sign_extended : out STD_LOGIC_VECTOR (31 downto 0));
end Signextension;

architecture Behavioral of Signextension is
signal pos_extender: std_logic_vector (15 downto 0):=(others=>'0');
signal neg_extender: std_logic_vector (15 downto 0):=(others=>'1');
begin
  process(Instr_15to0)is
  begin
    case Instr_15to0(15) is
      when '0' =>
        Sign_extended <= pos_extender & Instr_15to0;
      when '1' =>
        Sign_extended <= neg_extender & Instr_15to0;
      when others =>
    end case;
  end process;
end Behavioral;