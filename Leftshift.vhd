library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity Leftshift is port (
            Sin : in std_logic_vector(31 downto 0 );
            Sout : out std_logic_vector(31 downto 0 ));
end Leftshift;

architecture model of Leftshift is
begin
  Sout <= std_logic_vector(signed(Sin) sll 2);
end model;