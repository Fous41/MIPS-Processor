library ieee;
use ieee.std_logic_1164.all;

entity Registerfile_tb is
end Registerfile_tb;

architecture testbench of Registerfile_tb is
  component Registerfile port(
           Datain : in STD_LOGIC_VECTOR (31 downto 0);
           rAddr1 : in STD_LOGIC_VECTOR (4 downto 0);
           rAddr2 : in STD_LOGIC_VECTOR (4 downto 0);
           wAddr  : in STD_LOGIC_VECTOR (4 downto 0);
           we     : in STD_LOGIC;
           clk    : in STD_LOGIC;
           reset  : in STD_LOGIC;
         Dataout1 : out STD_LOGIC_VECTOR (31 downto 0);
         Dataout2 : out STD_LOGIC_VECTOR (31 downto 0));
  end component;

signal s_Datain, s_Dataout1, s_Dataout2: STD_LOGIC_VECTOR (31 downto 0);
signal s_rAddr1, s_rAddr2, s_wAddr : STD_LOGIC_VECTOR (4 downto 0);
signal s_we, s_clk, s_reset : STD_LOGIC;
begin
  UUT: Registerfile port map(Datain=>s_Datain, rAddr1=>s_rAddr1, rAddr2=>s_rAddr2, wAddr=>s_wAddr,
  we=>s_we, clk=>s_clk, reset=>s_reset, Dataout1=>s_Dataout1, Dataout2=>s_Dataout2);
  process
    begin
      s_reset<='1'; s_clk<='1'; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
      s_reset<='0'; s_clk<='1'; s_we<='1'; s_wAddr<="00100"; s_Datain<=x"00000006"; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
      s_clk<='1'; s_wAddr<="00101"; s_Datain<=x"00000009"; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
      s_clk<='1'; s_wAddr<="00110"; s_Datain<=x"00000003"; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
      
      s_clk<='1'; s_we<='0'; s_rAddr1<="00100"; s_rAddr2<="00101"; wait for 20 ps;
      s_clk<='0'; wait for 20 ps;
  end process;
end testbench;
