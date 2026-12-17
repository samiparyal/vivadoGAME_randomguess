library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Number_Guesser_tb is
end Number_Guesser_tb;

architecture Behavioral of Number_Guesser_tb is
    signal clk : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '0';
    signal user_guess : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal higher_lower_correct : STD_LOGIC_VECTOR(6 downto 0);
    signal seg_guess : STD_LOGIC_VECTOR(6 downto 0);

begin
    UUT: entity work.Number_Guesser
        port map (
            clk => clk,
            reset => reset,
            user_guess => user_guess,
            higher_lower_correct => higher_lower_correct,
            seg_guess => seg_guess
        );


   clk_process: process
    begin
    loop
        clk <= not clk;
        wait for 5 ns;  
    end loop;
    end process;


    stim_proc: process
    begin
        -- Reset the system and set the secret number
        reset <= '1';
        wait for 10 ns;
        reset <= '0';
        wait for 10 ns;

        -- Guessing wrong number (higher)
        user_guess <= "1010"; -- 10
        wait for 10 ns;
        
        -- Guessing wrong number (lower)
        user_guess <= "0010"; -- 2
        wait for 10 ns;
        
        -- Guessing the correct number (assuming secret is 9)
        user_guess <= "1001"; -- 9
        wait for 10 ns;
        
        -- Test 4: Another incorrect guess
        user_guess <= "0101"; -- 5
        wait for 10 ns;

        wait;
    end process;
end Behavioral;
