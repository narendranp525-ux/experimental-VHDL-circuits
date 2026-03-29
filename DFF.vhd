library ieee ;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dff is 
port(
D : in std_logic ;
Q : out std_logic ;
clk : in std_logic
);
end entity ;  


architecture dataflow of dff is 
signal Q_out : std_logic := '0';
begin 

Q_out <= D ;

process(clk)
begin
if ( rising_edge (clk) ) then

Q <= Q_out ;

end if ;
end process;

end architecture ;
