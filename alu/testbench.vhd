library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity testbench is
end testbench;

architecture arch_testbench of testbench is

    component ALU
        Port (
            A       : in  STD_LOGIC_VECTOR(7 downto 0);
            B       : in  STD_LOGIC_VECTOR(7 downto 0);
            ALU_Sel : in  STD_LOGIC_VECTOR(2 downto 0);
            Result  : out STD_LOGIC_VECTOR(7 downto 0);
            NZVC    : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

 
    signal A       : STD_LOGIC_VECTOR(7 downto 0);
    signal B       : STD_LOGIC_VECTOR(7 downto 0);
    signal ALU_Sel : STD_LOGIC_VECTOR(2 downto 0);
    signal Result  : STD_LOGIC_VECTOR(7 downto 0);
    signal NZVC    : STD_LOGIC_VECTOR(3 downto 0);

begin

    uut: ALU
        port map (
            A       => A,
            B       => B,
            ALU_Sel => ALU_Sel,
            Result  => Result,
            NZVC    => NZVC
        );

    -- Estímulos
    stim_proc: process
    begin

        -- PRUEBAS DE SUMA

        -- 10 + 10 = 20
        A <= "00001010";
        B <= "00001010";
        ALU_Sel <= "000";
        wait for 20 ns;

        -- 50 + 2 = 52
        A <= "00110010";
        B <= "00000010";
        ALU_Sel <= "000";
        wait for 20 ns;

        -- 250 + 10 = 4 con Carry
        A <= "11111010";     
        B <= "00001010";     
        ALU_Sel <= "000";    
        wait for 20 ns;

        -- 126 + 5 = overflow con signo
        A <= "01111110";     
        B <= "00000101";     
        ALU_Sel <= "000";    
        wait for 20 ns;

        -- 12 + (-12) = 0
        A <= "00001100";     
        B <= "11110100";     
        ALU_Sel <= "000";    
        wait for 20 ns;


        -- PRUEBAS DE RESTA

        -- 12 - 10 = 2
        A <= "00001100";
        B <= "00001010";
        ALU_Sel <= "001";
        wait for 20 ns;

        -- 15 - 15 = 0 
        A <= "00001111";
        B <= "00001111";
        ALU_Sel <= "001";
        wait for 20 ns;

        -- 8 - 9 = -1 
        A <= "00001000";
        B <= "00001001";
        ALU_Sel <= "001";
        wait for 20 ns;
        
        
        -- 127 - 2 genera overflow con signo
        A <= "10000001";     -- -127 en complemento a 2
        B <= "00000010";     -- 2
        ALU_Sel <= "001";    -- Resta
        wait for 20 ns;

        wait;

    end process;

end arch_testbench;
