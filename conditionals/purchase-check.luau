-- Operators and conditionals: purchase check

local card = nil
local cash = 100
local item = 20

if card == nil then
	cash = cash - item
elseif cash < item then
	print("You don't have enough money.")
else
	card = card - item
end

print("I have", cash, "dollars left.")

if cash % 2 == 0 then
	print("I have an even number of dollars left.")
else
	print("I have an odd number of dollars left.")
end
