library ieee;
use ieee.std_logic_1164.all;

entity l4dp is
    port(
        GReset, GClock, kbData, kbClock : in std_logic;
        BCD1, BCD2 : out std_logic_vector(3 downto 0)
    );
end l4dp;

architecture structural of l4dp is

    component l4controller
        port(
            GReset, GClock, kbData, kbClock : in std_logic;
            s, l, dSerial : out std_logic
        );
    end component;

    component rshreg
        port(
            serialIn, shift, load, GClock, GReset : in std_logic;
            q : out std_logic_vector(7 downto 0)
        );
    end component;

    signal shift : std_logic;
    signal load : std_logic;
    signal serialData : std_logic;
    signal scanCode : std_logic_vector(7 downto 0);

begin

    controller : l4controller
        port map(
            GReset => GReset,
            GClock => GClock,
            kbData => kbData,
            kbClock => kbClock,
            s => shift,
            l => load,
            dSerial => serialData
        );

    shiftReg : rshreg
        port map(
            serialIn => serialData,
            shift => shift,
            load => load,
            GClock => GClock,
            GReset => GReset,
            q => scanCode
        );

    BCD1 <= scanCode(7 downto 4);
    BCD2 <= scanCode(3 downto 0);

end structural;