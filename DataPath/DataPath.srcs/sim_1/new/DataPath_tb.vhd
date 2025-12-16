library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DataPath_tb is
end DataPath_tb;

architecture sim of DataPath_tb is
    -- DUT signals
    signal CLK       : std_logic := '0';
    signal RESET     : std_logic := '1';
    signal instr     : std_logic_vector(31 downto 0) := (others => '0');
    signal readdata  : std_logic_vector(31 downto 0) := (others => '0');
    signal ALUOUT    : std_logic_vector(31 downto 0);
    signal writedata : std_logic_vector(31 downto 0);
    signal MemtoReg  : std_logic := '0';
    signal pcsrc     : std_logic := '0';
    signal alusrc    : std_logic := '0';
    signal regdst    : std_logic := '0';
    signal regwrite  : std_logic := '0';
    signal jump      : std_logic := '0';
    signal alucontrol: std_logic_vector(3 downto 0) := "010"; -- e.g. ADD
    signal zero      : std_logic;
    signal pc        : std_logic_vector(31 downto 0);
begin
    -- clock
    CLK <= not CLK after 5 ns;

    -- DUT instance
    DUT: entity work.DataPath
        port map (
            CLK       => CLK,
            RESET     => RESET,
            instr     => instr,
            readdata  => readdata,
            ALUOUT    => ALUOUT,
            writedata => writedata,
            MemtoReg  => MemtoReg,
            pcsrc     => pcsrc,
            alusrc    => alusrc,
            regdst    => regdst,
            regwrite  => regwrite,
            jump      => jump,
            alucontrol=> alucontrol,
            zero      => zero,
            pc        => pc
        );

    -- stimulus
    stim: process
    begin
        -- reset
        RESET <= '1';
        wait for 20 ns;
        RESET <= '0';

        -- simple R-type add: set control lines for RegWrite, RegDst, ALUSrc=0, MemtoReg=0
        regwrite <= '1';
        regdst   <= '1';
        alusrc   <= '0';
        MemtoReg <= '0';
        pcsrc    <= '0';
        jump     <= '0';
        alucontrol <= "010";  -- ADD, must match your ALU decoding

        -- put some instruction encoding in instr if your RegisterFile uses it
        -- and maybe initialize RegisterFile with known values using its own tb.

        wait for 200 ns;
        wait;
    end process;
end sim;
