library ieee;
use ieee.std_logic_1164.all;

entity Mux5_2to1 is port (
              MUXin1 : in std_logic_vector(4 downto 0);
              MUXin2 : in std_logic_vector(4 downto 0);
              MUXout : out std_logic_vector(4 downto 0);
              sel    : in std_logic);
end Mux5_2to1;

architecture model of Mux5_2to1 is
begin
  MUXout <= MUXin1 when sel='0' else MUXin2 when sel='1';
end model;