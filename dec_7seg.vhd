library ieee;
use ieee.std_logic_1164.all;

entity dec_7seg is
    port(
        i_hexDigit : in std_logic_vector(3 downto 0);
        o_segment_a, o_segment_b, o_segment_c,
        o_segment_d, o_segment_e, o_segment_f,
        o_segment_g : out std_logic
    );
end dec_7seg;

architecture structural of dec_7seg is

    signal x3, x2, x1, x0 : std_logic;
    signal m : std_logic_vector(15 downto 0);

begin

    x3 <= i_hexDigit(3);
    x2 <= i_hexDigit(2);
    x1 <= i_hexDigit(1);
    x0 <= i_hexDigit(0);

    m(0)  <= not(x3) and not(x2) and not(x1) and not(x0);
    m(1)  <= not(x3) and not(x2) and not(x1) and x0;
    m(2)  <= not(x3) and not(x2) and x1 and not(x0);
    m(3)  <= not(x3) and not(x2) and x1 and x0;

    m(4)  <= not(x3) and x2 and not(x1) and not(x0);
    m(5)  <= not(x3) and x2 and not(x1) and x0;
    m(6)  <= not(x3) and x2 and x1 and not(x0);
    m(7)  <= not(x3) and x2 and x1 and x0;

    m(8)  <= x3 and not(x2) and not(x1) and not(x0);
    m(9)  <= x3 and not(x2) and not(x1) and x0;
    m(10) <= x3 and not(x2) and x1 and not(x0);
    m(11) <= x3 and not(x2) and x1 and x0;

    m(12) <= x3 and x2 and not(x1) and not(x0);
    m(13) <= x3 and x2 and not(x1) and x0;
    m(14) <= x3 and x2 and x1 and not(x0);
    m(15) <= x3 and x2 and x1 and x0;

    o_segment_a <= m(1) or m(4) or m(11) or m(13);

    o_segment_b <= m(5) or m(6) or m(11) or m(12)
                   or m(14) or m(15);

    o_segment_c <= m(2) or m(12) or m(14) or m(15);

    o_segment_d <= m(1) or m(4) or m(7) or m(10)
                   or m(15);

    o_segment_e <= m(1) or m(3) or m(4) or m(5)
                   or m(7) or m(9);

    o_segment_f <= m(1) or m(2) or m(3) or m(7)
                   or m(13);

    o_segment_g <= m(0) or m(1) or m(7) or m(12);

end structural;