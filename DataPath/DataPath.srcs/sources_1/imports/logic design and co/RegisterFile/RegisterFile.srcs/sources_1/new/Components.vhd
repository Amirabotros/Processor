library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package Components is

    component D_FlipFlop is
        port( clk : in STD_LOGIC;
              d   : in STD_LOGIC_VECTOR (31 downto 0);
              drst : in STD_LOGIC;
              q   : out STD_LOGIC_VECTOR (31 downto 0);
              l   : in STD_LOGIC);
    end component;


    component Decoder is
        port( writeadrs : in STD_LOGIC_VECTOR (4 downto 0);
              dcdr      : out STD_LOGIC_VECTOR (31 downto 0));
    end component;

    component Mux32 is
        port( sel : in STD_LOGIC_VECTOR (4 downto 0);
              in0, in1, in2, in3, in4, in5, in6, in7, in8, in9, in10, in11, in12, in13, in14, in15, in16, in17, in18, in19, in20, in21, in22, in23, in24, in25, in26, in27, in28, in29, in30, in31: in STD_LOGIC_VECTOR (31 downto 0); 
              y : out STD_LOGIC_VECTOR (31 downto 0));
    end component;

end Components;