library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity Registerfile is
    Port ( Datain : in STD_LOGIC_VECTOR (31 downto 0);
           rAddr1 : in STD_LOGIC_VECTOR (4 downto 0);
           rAddr2 : in STD_LOGIC_VECTOR (4 downto 0);
           wAddr  : in STD_LOGIC_VECTOR (4 downto 0);
           we     : in STD_LOGIC;
           clk    : in STD_LOGIC;
           reset  : in STD_LOGIC;
         Dataout1 : out STD_LOGIC_VECTOR (31 downto 0);
         Dataout2 : out STD_LOGIC_VECTOR (31 downto 0));
end Registerfile;

architecture Behavioral of Registerfile is
type registers is array(0 to 15) of std_logic_vector(31 downto 0);
signal reg_mem: registers:=(others => x"00000000");

signal start: registers := (others => x"00000000");

begin
  write_process : process(clk)
  begin
  if(reset = '1')then
    reg_mem <= start;
  else
  if (clk'event and clk='0') then
    if (we='1') then
      reg_mem(to_integer(unsigned(wAddr))) <= Datain;
    end if;
  end if;
end if;
end process;
Dataout1 <= reg_mem(to_integer(unsigned(rAddr1)));
Dataout2 <= reg_mem(to_integer(unsigned(rAddr2)));
end Behavioral;
