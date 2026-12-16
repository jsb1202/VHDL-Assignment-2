library ieee;
use ieee.std_logic_1164.all;

entity letters is
  port (
    sel : in  std_logic_vector(2 downto 0);
    seg : out std_logic_vector(6 downto 0)
  );
end entity letters;

architecture behavioral of letters is
begin
  -- seg = g f e d c b a, 1 = segment on
  with sel select
    seg <= "1110111" when "000",
           "1111100" when "001",
           "0111001" when "010",
           "1011110" when "011",
           "1110001" when "100",
           "0111101" when "101",
           "0000000" when others;
  -- 000:A  001:b  010:C  011:d  100:F  101:G  others:off
end architecture behavioral;
