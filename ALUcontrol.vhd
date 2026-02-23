library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ALUcontrol is
          Port ( OP_5to0 : in STD_LOGIC_VECTOR (5 downto 0);
                  ALU_op : in STD_LOGIC_VECTOR (1 downto 0);
                operation : out STD_LOGIC_VECTOR (3 downto 0));
end ALUcontrol;

architecture Behavioral of ALUcontrol is
begin
  process(ALU_op, OP_5to0)
    begin
        case ALU_op is
            when "00" =>
                operation <= "0010";
            when "01" => 
                operation <= "1011";
            when "10" => 
                case OP_5to0 is
                    when "100000" => operation <= "0010";
                    when "100010" => operation <= "0110";
                    when others    => operation <= "0000"; 
                end case;
            when others =>
                operation <= "0000";
        end case;
    end process;
end Behavioral;
