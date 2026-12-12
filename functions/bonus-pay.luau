-- Functions: guard clauses and multiple returns

local function bonusPay(hoursWorked, goodMerit)
	if hoursWorked < 40 then
		return false, "No bonus pay"
	end

	if goodMerit == false then
		return false, "No bonus pay"
	end

	return true, "Bonus pay"
end

local mark, m = bonusPay(54, true)
print(mark, m)

local steve, s = bonusPay(39, false)
print(steve, s)

local jacob, j = bonusPay(35, true)
print(jacob, j)
