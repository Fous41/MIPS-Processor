library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity PC is port(
          inPC : in std_logic_vector(31 downto 0);
          outPC : out std_logic_vector(31 downto 0);
          clk : in std_logic;
          rst : in std_logic);
end PC;

architecture behavioral of PC is
begin
  process(clk)
    begin
    if rst='1' then
      outPC <= x"00000000";
    elsif (clk'event and clk='0') then
      outPC <= inPC;
    end if;
  end process;
end behavioral;