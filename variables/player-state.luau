-- Variables and types: player state

local player = "player1"
local coins = 0
local keyOwned = true
local tool = nil

coins = coins + 10
keyOwned = not keyOwned

print(coins, keyOwned)
