library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Control is
    Port ( OP_5to0 : in STD_LOGIC_VECTOR (5 downto 0);
            RegDst : out STD_LOGIC;
          RegWrite : out STD_LOGIC;
            ALUSrc : out STD_LOGIC;
            Branch : out STD_LOGIC;
           MemRead : out STD_LOGIC;
          MemWrite : out STD_LOGIC;
          MemtoReg : out STD_LOGIC;
            ALU_op : out STD_LOGIC_VECTOR (1 downto 0));
end Control;

architecture Behavioral of Control is
begin
  process(OP_5to0)
    begin
      case OP_5to0 is
        when "000000" =>
                ALU_op <= "10";
                RegDst <= '1';
                Branch <= '0';
                MemRead <= '0';
                MemtoReg <= '0';
                MemWrite <= '0';
                ALUSrc <= '0';
                RegWrite <= '1';
                
        when "001000"=> --addi
                ALU_op <= "00";
                RegDst <= '0';
                Branch <= '0';
                MemRead <= '0';
                MemtoReg <= '0';
                MemWrite <= '0';
                ALUSrc <= '1';
                RegWrite <= '1';
                
        when "100011"=> --lw
                ALU_op <= "00";
                RegDst <= '0';
                Branch <= '0';
                MemRead <= '1';
                MemtoReg <= '1';
                MemWrite <= '0';
                ALUSrc <= '1';
                RegWrite <= '0';
                
        when "101011"=> --sw
                ALU_op <= "00";
                RegDst <= 'X';
                Branch <= '0';
                MemRead <= '0';
                MemtoReg <= 'X';
                MemWrite <= '1';
                ALUSrc <= '1';
                RegWrite <= '0';
                
        when "000101" => --bne
                ALU_op <= "01";
                RegDst <= '0';
                Branch <= '1';
                MemRead <= '0';
                MemtoReg <= '0';
                MemWrite <= '0';
                ALUSrc <= '0';
                RegWrite <= '0';
                
        when others =>
                ALU_op <= "00";
                RegDst <= '0';
                Branch <= '0';
                MemRead <= '0';
                MemtoReg <= '0';
                MemWrite <= '0';
                ALUSrc <= '0';
                RegWrite <= '0';
        end case;
  end process;
end Behavioral;