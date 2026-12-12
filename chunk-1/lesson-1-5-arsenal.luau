-- Lesson 1.5 Tables: the arsenal system
-- Built in Roblox Studio from scratch, gate passed Dec 11, 2026

local arsenal = {
	{name = "katana", damage = 7, speed = 5},
	{name = "Shuriken", damage = 2, speed = 10},
	{name = "Nunchucks", damage = 5, speed = 7},
	{name = "Hammer", damage = 10, speed = 3}
}

local function totalDamage(arsenal)
	local total = 0

	for index, weapon in ipairs(arsenal) do
		total = total + weapon.damage
	end

	return total
end

print(totalDamage(arsenal))

local function strongest(arsenal)
	local highest = nil

	for index, weapon in ipairs(arsenal) do
		if highest == nil or weapon.damage > highest.damage then
			highest = weapon
		end
	end

	return highest
end

local best = strongest(arsenal)

if best then
	print(best.name, best.damage)
end

local function findWeapon(arsenal, name)
	for index, weapon in ipairs(arsenal) do
		if weapon.name == name then
			return weapon
		end
	end

	return nil
end

local found = findWeapon(arsenal, "katana")

if found then
	print(found.name, found.damage)
else
	print("Weapon not found")
end

local found2 = findWeapon(arsenal, "bow")

if found2 then
	print(found2.name, found2.damage)
else
	print("Weapon not found")
end

for index, weapon in ipairs(arsenal) do
	print(weapon.name)
end

table.insert(arsenal, 1, {
	name = "gun",
	damage = 10,
	speed = 10
})

table.remove(arsenal, 3)

for index, weapon in ipairs(arsenal) do
	print(weapon.name)
end

-- Reference semantics: alias shares the table
local weapon = arsenal[1]
weapon.damage = 9

print(arsenal[1].damage)

-- table.clone makes a shallow copy; the original does not move
local clone = table.clone(arsenal[2])
clone.damage = 10

print(arsenal[2].damage)
