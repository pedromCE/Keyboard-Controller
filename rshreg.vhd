library ieee;
use ieee.std_logic_1164.all;

entity rshreg is 
    port(
        serialIn, shift, load, GClock, GReset : in std_logic;
        q : out std_logic_vector(7 downto 0)
    );
end rshreg;

architecture behavioral of rshreg is
    signal reg : std_logic_vector(7 downto 0);
begin
    process(GClock, GReset)
    begin
        if GReset = '1' then
            reg <= "00000000";
            q <= "00000000";
        elsif rising_edge(GClock) then
            if load = '1' then
                q <= reg;
            elsif shift = '1' then
                reg <= serialIn & reg(7 downto 1);
            end if;
        end if;
    end process;

end behavioral;
