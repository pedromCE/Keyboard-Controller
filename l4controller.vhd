library ieee;
use ieee.std_logic_1164.all;

entity l4controller is
    port(
        GReset, GClock, kbData, kbClock : in std_logic;
        s, l, dSerial : out std_logic
    );
end l4controller;

architecture structural of l4controller is

    component dff
        port(
            d, GClock, GReset : in std_logic;
            q : out std_logic
        );
    end component;

    signal s0 : std_logic;
    signal s1 : std_logic;
    signal s2 : std_logic;
    signal s3 : std_logic;
    signal s4 : std_logic;
    signal s5 : std_logic;
    signal s6 : std_logic;
    signal s7 : std_logic;
    signal s8 : std_logic;
    signal s9 : std_logic;
    signal s10 : std_logic;
    signal s11 : std_logic;

    signal d0 : std_logic;
    signal d1 : std_logic;
    signal d2 : std_logic;
    signal d3 : std_logic;
    signal d4 : std_logic;
    signal d5 : std_logic;
    signal d6 : std_logic;
    signal d7 : std_logic;
    signal d8 : std_logic;
    signal d9 : std_logic;
    signal d10 : std_logic;
    signal d11 : std_logic;

    signal d0_inv : std_logic;
    signal s0_inv : std_logic;

    signal c1 : std_logic;
    signal c2 : std_logic;
    signal c3 : std_logic;

    signal E : std_logic;

    signal i1 : std_logic;
    signal i2 : std_logic;

begin

    ff1 : dff
        port map(kbClock, GClock, GReset, c1);

    ff2 : dff
        port map(c1, GClock, GReset, c2);

    ff3 : dff
        port map(c2, GClock, GReset, c3);

    ff4 : dff
        port map(kbData, GClock, GReset, i1);

    ff5 : dff
        port map(i1, GClock, GReset, i2);

    E <= c3 and not(c2);

    d0_inv <= not(d0);
    s0 <= not(s0_inv);

    ff6 : dff
        port map(d0_inv, GClock, GReset, s0_inv);

    ff7 : dff
        port map(d1, GClock, GReset, s1);

    ff8 : dff
        port map(d2, GClock, GReset, s2);

    ff9 : dff
        port map(d3, GClock, GReset, s3);

    ff10 : dff
        port map(d4, GClock, GReset, s4);

    ff11 : dff
        port map(d5, GClock, GReset, s5);

    ff12 : dff
        port map(d6, GClock, GReset, s6);

    ff13 : dff
        port map(d7, GClock, GReset, s7);

    ff14 : dff
        port map(d8, GClock, GReset, s8);

    ff15 : dff
        port map(d9, GClock, GReset, s9);

    ff16 : dff
        port map(d10, GClock, GReset, s10);

    ff17 : dff
        port map(d11, GClock, GReset, s11);

    d0 <= (s0 and (not(E) or i2))
          or s11
          or (s10 and E and not(i2));

    d1 <= (s0 and E and not(i2)) or (s1 and not(E));
    d2 <= (s1 and E) or (s2 and not(E));
    d3 <= (s2 and E) or (s3 and not(E));
    d4 <= (s3 and E) or (s4 and not(E));
    d5 <= (s4 and E) or (s5 and not(E));
    d6 <= (s5 and E) or (s6 and not(E));
    d7 <= (s6 and E) or (s7 and not(E));
    d8 <= (s7 and E) or (s8 and not(E));
    d9 <= (s8 and E) or (s9 and not(E));
    d10 <= (s9 and E) or (s10 and not(E));
    d11 <= s10 and E and i2;

    s <= E and (s1 or s2 or s3 or s4
                or s5 or s6 or s7 or s8);

    l <= s11;

    dSerial <= i2;

end structural;