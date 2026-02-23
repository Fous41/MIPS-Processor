library ieee;
use ieee.std_logic_1164.all;

entity ALUcontrol_tb is
end ALUcontrol_tb;

architecture testbench of ALUcontrol_tb is
  component ALUcontrol port(
                  OP_5to0 : in STD_LOGIC_VECTOR (5 downto 0);
                   ALU_op : in STD_LOGIC_VECTOR (1 downto 0);
                operation : out STD_LOGIC_VECTOR (3 downto 0));
  end component;

signal s_OP_5to0 : STD_LOGIC_VECTOR(5 downto 0);
signal s_ALU_op : STD_LOGIC_VECTOR(1 downto 0);
signal s_operation : STD_LOGIC_VECTOR(3 downto 0);

begin
  UUT: ALUcontrol port map(OP_5to0=>s_OP_5to0, ALU_op=>s_ALU_op, operation=>s_operation);
  process
    begin
      s_OP_5to0<="100000"; s_ALU_op<="10"; wait for 20 ps;
      s_OP_5to0<="100010"; s_ALU_op<="10"; wait for 20 ps;
      s_OP_5to0<="111111"; s_ALU_op<="00"; wait for 20 ps;
      s_OP_5to0<="111111"; s_ALU_op<="01"; wait for 20 ps;      
  end process;
end testbench;
