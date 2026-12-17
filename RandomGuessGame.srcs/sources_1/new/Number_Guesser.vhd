library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Number_Guesser is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           user_guess : in STD_LOGIC_VECTOR(3 downto 0);
           higher_lower_correct : out STD_LOGIC_VECTOR(6 downto 0);
           seg_guess : out STD_LOGIC_VECTOR(6 downto 0));
end Number_Guesser;

architecture Behavioral of Number_Guesser is
    signal secret_number : STD_LOGIC_VECTOR(3 downto 0);
    signal lfsr_random_number : STD_LOGIC_VECTOR(3 downto 0);
begin
    -- Instantiating LFSR Random Number Generator
    Random_Generator_Inst : entity work.Random_Generator
        port map (
            clk => clk,
            reset => reset,
            random_number => lfsr_random_number
        );

    process(clk, reset)
    begin
        if reset = '1' then
            secret_number <= lfsr_random_number; -- Lock in the random number at reset
            higher_lower_correct <= "1111111"; -- Clear display
        elsif rising_edge(clk) then
            if unsigned(user_guess) = unsigned(secret_number) then
                higher_lower_correct <= "0110001"; -- 'C' (Correct)
            elsif unsigned(user_guess) > unsigned(secret_number) then
                higher_lower_correct <= "1001000"; -- 'H' (Higher)
            else
                higher_lower_correct <= "1110001"; -- 'L' (Lower)
            end if;
        end if;
    end process;

    -- Displaying user guess on Seven Segment
    Seven_Segment_Decoder_Inst : entity work.Seven_Segment_Decoder
        port map (
            binary_in => user_guess, -- connects binary_in from SSD to user_guess input here
            seg_out => seg_guess -- gets value from seg_out from our SSD code
        );
end Behavioral;
