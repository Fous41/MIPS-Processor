library ieee;
use ieee.std_logic_1164.all;

entity Control_tb is
end Control_tb;

architecture testbench of Control_tb is
  component Control port(
           OP_5to0 : in STD_LOGIC_VECTOR (5 downto 0);
            RegDst : out STD_LOGIC;
          RegWrite : out STD_LOGIC;
            ALUSrc : out STD_LOGIC;
            Branch : out STD_LOGIC;
           MemRead : out STD_LOGIC;
          MemWrite : out STD_LOGIC;
          MemtoReg : out STD_LOGIC;
            ALU_op : out STD_LOGIC_VECTOR (1 downto 0));
  end component;

signal s_OP_5to0 : STD_LOGIC_VECTOR (5 downto 0);
signal s_ALU_op : STD_LOGIC_VECTOR (1 downto 0);
signal s_RegDst, s_RegWrite, s_ALUSrc, s_Branch, s_MemRead, s_MemWrite, s_MemtoReg : STD_LOGIC;
begin
  UUT: Control port map(OP_5to0=>s_OP_5to0, RegDst=>s_RegDst, RegWrite=>s_RegWrite, ALUSrc=>s_ALUSrc,
  Branch=>s_Branch, MemRead=>s_MemRead, MemWrite=>s_MemWrite, MemtoReg=>s_MemtoReg, ALU_op=>s_ALU_op);
  process
    begin
      s_OP_5to0<="001000"; wait for 20 ps;
      s_OP_5to0<="101011"; wait for 20 ps;
      s_OP_5to0<="000101"; wait for 20 ps;
  end process;
end testbench;

