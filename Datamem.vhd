library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity Datamem is port(
                Addr : in STD_LOGIC_VECTOR(31 downto 0);
                WriteData : in STD_LOGIC_VECTOR(31 downto 0);
                MemWrite : in STD_LOGIC;
                MemRead : in STD_LOGIC;
                reset : in STD_LOGIC;
                clk : in STD_LOGIC;
                OutData : out STD_LOGIC_VECTOR(31 downto 0)
  );
end Datamem;

architecture behavioral of Datamem is
  type ram is array(0 to 15) of STD_LOGIC_VECTOR(31 downto 0);
  signal ram_s: ram:=(others => x"00000000");

begin
  process(clk)
  begin
    if reset ='1' then
      ram_s <= (others => x"00000000"); 
    else 
    if(clk'event and clk='0') then
      if MemWrite = '1' then
          ram_s(to_integer(unsigned(Addr))) <= WriteData;
      end if;
  end if;
  end if;
  if MemRead = '1' then
      OutData <= ram_s(to_integer(unsigned(Addr)));
  end if;
end process;
end behavioral;