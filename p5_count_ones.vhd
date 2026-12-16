library ieee;
use ieee.std_logic_1164.all;

entity count_ones is
  port (
    vt  : in  std_logic_vector(12 downto 0);
    en  : in  std_logic;
    seg : out std_logic_vector(6 downto 0)
  );
end entity count_ones;

architecture behavioral of count_ones is
begin
  process (vt, en)
    variable n : integer range 0 to 15;
  begin
    n := 0;
    for i in 0 to 12 loop
      if vt(i) = '1' then
        n := n + 1;
      end if;
    end loop;

    -- seg = g f e d c b a, 1 = segment on
    if en = '1' then
      case n is
        when 0  => seg <= "0111111";
        when 1  => seg <= "0000110";
        when 2  => seg <= "1011011";
        when 3  => seg <= "1001111";
        when 4  => seg <= "1100110";
        when 5  => seg <= "1101101";
        when 6  => seg <= "1111101";
        when 7  => seg <= "0000111";
        when 8  => seg <= "1111111";
        when 9  => seg <= "1100111";
        when 10 => seg <= "1110111";
        when 11 => seg <= "1111100";
        when 12 => seg <= "0111001";
        when 13 => seg <= "1011110";
        when 14 => seg <= "1111001";
        when 15 => seg <= "1110001";
      end case;
    else
      seg <= "0000000";
    end if;
  end process;
end architecture behavioral;
