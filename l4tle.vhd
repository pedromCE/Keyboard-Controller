library ieee;
use ieee.std_logic_1164.all;

entity l4tle is
    port(
        GReset, GClock, kbData, kbClock : in std_logic;
        seg1, seg2 : out std_logic_vector(6 downto 0)
    );
end l4tle;

architecture structural of l4tle is

    component l4dp
        port(
            GReset, GClock, kbData, kbClock : in std_logic;
            BCD1, BCD2 : out std_logic_vector(3 downto 0)
        );
    end component;

    component dec_7seg 
        PORT(i_hexDigit	: IN STD_LOGIC_VECTOR(3 downto 0);
	     o_segment_a, o_segment_b, o_segment_c, o_segment_d, o_segment_e, 
	     o_segment_f, o_segment_g : OUT STD_LOGIC);
    end component;

    signal BCD1 : std_logic_vector(3 downto 0);
    signal BCD2 : std_logic_vector(3 downto 0);

begin
    keyboard : l4dp
        port map(
            GReset => GReset,
            GClock => GClock,
            kbData => kbData,
            kbClock => kbClock,
            BCD1 => BCD1,
            BCD2 => BCD2
        );

    decoder1 : dec_7seg
        port map(
            i_hexDigit => BCD1,
            o_segment_a => seg1(6),
            o_segment_b => seg1(5),
            o_segment_c => seg1(4),
            o_segment_d => seg1(3),
            o_segment_e => seg1(2),
            o_segment_f => seg1(1),
            o_segment_g => seg1(0)
        );

    decoder2 : dec_7seg
        port map(
            i_hexDigit => BCD2,
            o_segment_a => seg2(6),
            o_segment_b => seg2(5),
            o_segment_c => seg2(4),
            o_segment_d => seg2(3),
            o_segment_e => seg2(2),
            o_segment_f => seg2(1),
            o_segment_g => seg2(0)
        );

end structural;