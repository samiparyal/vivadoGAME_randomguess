library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Random_Generator is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           random_number : out STD_LOGIC_VECTOR(3 downto 0));
end Random_Generator;

architecture Behavioral of Random_Generator is
    signal lfsr : STD_LOGIC_VECTOR(3 downto 0) := "1001";  
    signal feedback : STD_LOGIC;
begin
    process(clk, reset)
    begin
        if reset = '1' then
            lfsr <= "1001";  -- Reset LFSR
        elsif rising_edge(clk) then
            feedback <= lfsr(3) xor lfsr(2); -- taking bich ko two numbers and xor-ing them
            lfsr <= feedback & lfsr(3 downto 1);  --  then shifting 3 bits to right and adding the random value at left
        end if; -- done like this to generate kind of random number 
    end process;
    random_number <= lfsr;
end Behavioral;
