-- Loops: countdown, while earning, and break

for i = 10, 1, -1 do
	print(i)
	task.wait(1)
end

local money = 0

while money < 50 do
	money = money + 10
	print(money)
	task.wait(1)
end

local savings = 0

while savings < 50 do
	savings = savings + 5
	print(savings)

	if savings == 25 then
		break
	end
end
