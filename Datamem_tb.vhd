library ieee;
use ieee.std_logic_1164.all;

entity Datamem_tb is
end Datamem_tb;

architecture testbench of Datamem_tb is
  component Datamem port(
                Addr : in STD_LOGIC_VECTOR(31 downto 0);
                WriteData : in STD_LOGIC_VECTOR(31 downto 0);
                MemWrite : in STD_LOGIC;
                MemRead : in STD_LOGIC;
                reset : in STD_LOGIC;
                clk : in STD_LOGIC;
                OutData : out STD_LOGIC_VECTOR(31 downto 0));
  end component;

signal s_Addr : STD_LOGIC_VECTOR(31 downto 0);
signal s_WriteData, s_OutData : STD_LOGIC_VECTOR(31 downto 0);
signal s_MemWrite, s_MemRead, s_reset, s_clk : STD_LOGIC;
begin
  UUT: Datamem port map(Addr=>s_Addr, WriteData=>s_WriteData, MemWrite=>s_MemWrite, MemRead=>s_MemRead,
  reset=>s_reset, clk=>s_clk, OutData=>s_OutData);
  process
    begin
      s_reset<='1'; s_clk<='1'; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
      s_reset<='0'; s_clk<='1'; s_MemRead<='0'; s_MemWrite<='1'; s_Addr<=x"00000002"; s_WriteData<=x"00000009"; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
      s_clk<='1';  s_Addr<=x"00000003"; s_WriteData<=x"00000004"; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
      s_clk<='1'; s_MemRead<='1'; s_MemWrite<='0'; s_Addr<=x"00000002"; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
  end process;
end testbench;

