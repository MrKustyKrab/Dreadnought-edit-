local dread = data.raw["car"]["kj_40kdreadnought"]


dread.healing_per_tick = 0.16667
dread.allow_passengers = true
dread.immune_to_all_impacts = true
dread.max_health = 7000
dread.weight =  50000
dread.consumption = "250kW"
dread.resistances = {
    {
        type = "physical",
        decrease = 20,
        percent = 65
    },
    {
        type = "explosion",
        decrease = 50,
        percent = 85
    },
    {
        type = "acid",
        decrease = 20,
        percent = 60
    },
    {
        type = "fire",
        decrease = 20,
        percent = 90
    },
    {
        type = "impact",
        decrease = 20,
        percent = 90
    }
}

local canonen = data.raw["projectile"]["kj_dreadnought"]
local canonen_exp = canonen.final_action.action_delivery.target_effects[2].action

canonen.piercing_damage = 350
canonen.action.action_delivery.target_effects[1].damage = {amount = 300 , type = "physical"}
canonen_exp.radius = 7
canonen_exp.action_delivery.target_effects[1].damage = {amount = 1000, type = "explosion"}

local bolter = data.raw["projectile"]["kj_bolt_projectile"]
local bolter_exp = bolter.final_action.action_delivery.target_effects[2].action

bolter.piercing_damage = 550
bolter.action.action_delivery.target_effects[1].damage = {amount = 260, type = "physical"}
bolter.action.action_delivery.target_effects[2].distance = 0.25
bolter_exp.radius = 1
bolter_exp.action_delivery.target_effects[1].damage = {amount = 200, type = "explosion"}

local gastank = data.raw["item"]["kj_gasbarrel"]
local gastank_recipe = data.raw["recipe"]["kj_gasbarrel"]

gastank.fuel_value = "180MJ"
gastank_recipe.ingredients[1].amount = 150
gastank_recipe.energy_required = 12.5
