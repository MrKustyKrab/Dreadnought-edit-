local utils = require("__kj_vehicles__.utils")
local dread = data.raw["car"]["kj_40kdreadnought"]
local modname = "__Dreadnought-Rework__"

dread.turret_animation.layers =
{
    utils.layerMaker(modname, "", "dreadnought", 1000, {1,1}, {8,8}, 2, 3),
    utils.layerMaker(modname, "", "dreadnought", 1000, {1,1}, {8,8}, 2, 4),
    utils.layerMaker(modname, "shadow", "dreadnought", 1000, {1,1}, {8,8}, 2, 5),
}
dread.light_animation =
{
    layers =
    {
        utils.layerMaker(modname, "", "dreadnought", 1000, {1,4}, {8,8}, 2, 3),
    },
}
dread.animation =
{
    layers =
    {
        utils.layerMaker(modname, "", "dreadnought", 1000, {4,1}, {4,8}, 16, 1, nil, 1),
        utils.layerMaker(modname, "shadow", "dreadnought", 1000, {4,1}, {4,8}, 16, 2, nil, 1),
    }
}