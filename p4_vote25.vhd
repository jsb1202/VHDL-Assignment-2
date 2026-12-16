library ieee;
use ieee.std_logic_1164.all;

entity vote25 is
  port (
    vote   : in  std_logic_vector(24 downto 0);
    result : out std_logic
  );
end entity vote25;

architecture behavioral of vote25 is
begin
  process (vote)
    variable n : integer range 0 to 25;
  begin
    n := 0;
    for i in 0 to 24 loop
      if vote(i) = '1' then
        n := n + 1;
      end if;
    end loop;

    -- majority of 25 is 13 or more
    if n >= 13 then
      result <= '1';
    else
      result <= '0';
    end if;
  end process;
end architecture behavioral;
