library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity ram96x8 is
    port(
        address  : in  std_logic_vector(7 downto 0);
        data_in  : in  std_logic_vector(7 downto 0);
        write    : in  std_logic;
        clock    : in  std_logic;
        data_out : out std_logic_vector(7 downto 0)
    );
end ram96x8;

architecture architecture_ram96x8 of ram96x8 is
    type ram_type is array(0 to 95) of std_logic_vector(7 downto 0);
    signal RAM : ram_type := (others => (others => '0'));
begin

    process(clock)
        variable ram_index : integer range 0 to 95;
    begin
        if rising_edge(clock) then
            if unsigned(address) >= 128 and unsigned(address) <= 223 then
                ram_index := to_integer(unsigned(address)) - 128;

                if write = '1' then
                    RAM(ram_index) <= data_in;
                end if;

                data_out <= RAM(ram_index);
            else
                data_out <= x"00";
            end if;
        end if;
    end process;

end architecture_ram96x8;