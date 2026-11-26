library ieee;
use ieee.std_logic_1164.all;

entity dff is
    port(
        d : in std_logic;
        GClock, GReset : in std_logic;
        q : out std_logic
    );
end dff;

architecture behavioral of dff is
begin

    process(GClock, GReset)
    begin
        if GReset = '1' then
            q <= '0';
        elsif rising_edge(GClock) then
            q <= d;
        end if;
    end process;

end behavioral;
