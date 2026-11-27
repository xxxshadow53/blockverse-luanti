-- Kagan_RobCraft / BLOCKVERSE
-- Orijinal icerik modu. Luanti Lua API'si LGPL-2.1-or-later.

local MOD = "blockverse"
local WATER_ALPHA = "^[opacity:170"

local function n(name)
	return MOD .. ":" .. name
end

local function reg_node(name, def)
	core.register_node(n(name), def)
end

local function reg_item(name, def)
	core.register_craftitem(n(name), def)
end

--------------------------------------------------------------------------------
-- Bloklar
--------------------------------------------------------------------------------

reg_node("stone", {
	description = "BLOCKVERSE Tasi",
	tiles = {"bv_stone.png"},
	groups = {cracky = 3, stone = 1},
	drop = n("cobble"),
	sounds = nil,
})

reg_node("cobble", {
	description = "Yontulmus Tas",
	tiles = {"bv_cobble.png"},
	groups = {cracky = 3, stone = 1},
})

reg_node("dirt", {
	description = "Toprak",
	tiles = {"bv_dirt.png"},
	groups = {crumbly = 3, soil = 1},
})

reg_node("dirt_with_grass", {
	description = "Cimenli Toprak",
	tiles = {"bv_grass_top.png", "bv_dirt.png", "bv_grass_side.png",
		"bv_grass_side.png", "bv_grass_side.png", "bv_grass_side.png"},
	groups = {crumbly = 3, soil = 1},
})

reg_node("dirt_with_snow", {
	description = "Karli Toprak",
	tiles = {"bv_snow.png", "bv_dirt.png", "bv_snow_side.png",
		"bv_snow_side.png", "bv_snow_side.png", "bv_snow_side.png"},
	groups = {crumbly = 3, soil = 1},
})

reg_node("sand", {
	description = "Kum",
	tiles = {"bv_sand.png"},
	groups = {crumbly = 3},
})

reg_node("gravel", {
	description = "Cakil",
	tiles = {"bv_gravel.png"},
	groups = {crumbly = 2},
})

reg_node("obsidian", {
	description = "Obsidyen",
	tiles = {"bv_obsidian.png"},
	groups = {cracky = 1, level = 3},
})

reg_node("brick", {
	description = "BLOCKVERSE Tuglasi",
	tiles = {"bv_brick.png"},
	groups = {cracky = 2},
})

reg_node("glowstone", {
	description = "Isik Tasi",
	tiles = {"bv_glowstone.png"},
	light_source = 13,
	groups = {cracky = 2},
})

reg_node("tree", {
	description = "Agac Govdesi",
	tiles = {"bv_tree_top.png", "bv_tree_top.png", "bv_tree.png"},
	is_ground_content = false,
	groups = {choppy = 2, oddly_breakable_by_hand = 1},
})

reg_node("leaves", {
	description = "Yaprak",
	drawtype = "allfaces_optional",
	tiles = {"bv_leaves.png"},
	paramtype = "light",
	is_ground_content = false,
	groups = {snappy = 3, leafdecay = 3},
})

reg_node("grass", {
	description = "Cimen",
	drawtype = "plantlike",
	tiles = {"bv_grass_plant.png"},
	inventory_image = "bv_grass_plant.png",
	wield_image = "bv_grass_plant.png",
	paramtype = "light",
	sunlight_propagates = true,
	walkable = false,
	buildable_to = true,
	groups = {snappy = 3, attached_node = 1},
	selection_box = {
		type = "fixed",
		fixed = {-0.4, -0.5, -0.4, 0.4, 0.15, 0.4},
	},
})

reg_node("apple", {
	description = "Elma",
	drawtype = "plantlike",
	tiles = {"bv_apple.png"},
	inventory_image = "bv_apple.png",
	paramtype = "light",
	walkable = false,
	groups = {snappy = 3},
})

reg_node("coal_ore", {
	description = "Komur Cevheri",
	tiles = {"bv_coal_ore.png"},
	groups = {cracky = 3},
	drop = n("coal_lump"),
})

reg_node("iron_ore", {
	description = "Demir Cevheri",
	tiles = {"bv_iron_ore.png"},
	groups = {cracky = 3},
})

reg_node("gold_ore", {
	description = "Altin Cevheri",
	tiles = {"bv_gold_ore.png"},
	groups = {cracky = 3},
})

reg_node("diamond_ore", {
	description = "Elmas Cevheri",
	tiles = {"bv_diamond_ore.png"},
	groups = {cracky = 2, level = 2},
})

reg_node("torch", {
	description = "Mesale",
	drawtype = "plantlike",
	tiles = {"bv_torch.png"},
	inventory_image = "bv_torch.png",
	wield_image = "bv_torch.png",
	paramtype = "light",
	sunlight_propagates = true,
	walkable = false,
	buildable_to = true,
	light_source = 14,
	groups = {choppy = 1, attached_node = 1},
	selection_box = {
		type = "fixed",
		fixed = {-0.15, -0.5, -0.15, 0.15, 0.5, 0.15},
	},
})

-- Sivilar: su, nehir suyu, lav
reg_node("water_source", {
	description = "Su Kaynagi",
	drawtype = "liquid",
	waving = 3,
	tiles = {"bv_water.png" .. WATER_ALPHA},
	special_tiles = {
		{name = "bv_water.png" .. WATER_ALPHA, backface_culling = false},
		{name = "bv_water.png" .. WATER_ALPHA, backface_culling = true},
	},
	use_texture_alpha = "blend",
	paramtype = "light",
	walkable = false,
	pointable = false,
	diggable = false,
	buildable_to = true,
	is_ground_content = false,
	drowning = 1,
	liquidtype = "source",
	liquid_alternative_flowing = n("water_flowing"),
	liquid_alternative_source = n("water_source"),
	liquid_viscosity = 1,
	post_effect_color = {a = 72, r = 24, g = 70, b = 150},
	groups = {water = 3, liquid = 3},
})

reg_node("water_flowing", {
	description = "Akan Su",
	drawtype = "flowingliquid",
	waving = 3,
	tiles = {"bv_water_flowing.png"},
	special_tiles = {
		{name = "bv_water_flowing.png" .. WATER_ALPHA, backface_culling = false},
		{name = "bv_water_flowing.png" .. WATER_ALPHA, backface_culling = false},
	},
	use_texture_alpha = "blend",
	paramtype = "light",
	paramtype2 = "flowingliquid",
	walkable = false,
	pointable = false,
	diggable = false,
	buildable_to = true,
	is_ground_content = false,
	drowning = 1,
	liquidtype = "flowing",
	liquid_alternative_flowing = n("water_flowing"),
	liquid_alternative_source = n("water_source"),
	liquid_viscosity = 1,
	post_effect_color = {a = 72, r = 24, g = 70, b = 150},
	groups = {water = 3, liquid = 3},
})

reg_node("river_water_source", {
	description = "Nehir Suyu",
	drawtype = "liquid",
	waving = 3,
	tiles = {"bv_river_water.png" .. WATER_ALPHA},
	special_tiles = {
		{name = "bv_river_water.png" .. WATER_ALPHA, backface_culling = false},
		{name = "bv_river_water.png" .. WATER_ALPHA, backface_culling = true},
	},
	use_texture_alpha = "blend",
	paramtype = "light",
	walkable = false,
	pointable = false,
	diggable = false,
	buildable_to = true,
	is_ground_content = false,
	drowning = 1,
	liquidtype = "source",
	liquid_alternative_flowing = n("river_water_flowing"),
	liquid_alternative_source = n("river_water_source"),
	liquid_viscosity = 1,
	liquid_renewable = false,
	liquid_range = 2,
	post_effect_color = {a = 90, r = 18, g = 60, b = 90},
	groups = {water = 3, liquid = 3},
})

reg_node("river_water_flowing", {
	description = "Akan Nehir Suyu",
	drawtype = "flowingliquid",
	waving = 3,
	tiles = {"bv_river_water_flowing.png"},
	special_tiles = {
		{name = "bv_river_water_flowing.png" .. WATER_ALPHA, backface_culling = false},
		{name = "bv_river_water_flowing.png" .. WATER_ALPHA, backface_culling = false},
	},
	use_texture_alpha = "blend",
	paramtype = "light",
	paramtype2 = "flowingliquid",
	walkable = false,
	pointable = false,
	diggable = false,
	buildable_to = true,
	is_ground_content = false,
	drowning = 1,
	liquidtype = "flowing",
	liquid_alternative_flowing = n("river_water_flowing"),
	liquid_alternative_source = n("river_water_source"),
	liquid_viscosity = 1,
	liquid_renewable = false,
	liquid_range = 2,
	post_effect_color = {a = 90, r = 18, g = 60, b = 90},
	groups = {water = 3, liquid = 3},
})

reg_node("lava_source", {
	description = "Lav Kaynagi",
	drawtype = "liquid",
	tiles = {"bv_lava.png"},
	special_tiles = {
		{name = "bv_lava.png", backface_culling = false},
		{name = "bv_lava.png", backface_culling = true},
	},
	paramtype = "light",
	light_source = core.LIGHT_MAX,
	walkable = false,
	pointable = false,
	diggable = false,
	buildable_to = true,
	is_ground_content = false,
	drowning = 1,
	damage_per_second = 4,
	liquidtype = "source",
	liquid_alternative_flowing = n("lava_flowing"),
	liquid_alternative_source = n("lava_source"),
	liquid_viscosity = 7,
	post_effect_color = {a = 192, r = 255, g = 64, b = 0},
	groups = {lava = 3, liquid = 1},
})

reg_node("lava_flowing", {
	description = "Akan Lav",
	drawtype = "flowingliquid",
	tiles = {"bv_lava_flowing.png"},
	special_tiles = {
		{name = "bv_lava_flowing.png", backface_culling = false},
		{name = "bv_lava_flowing.png", backface_culling = false},
	},
	paramtype = "light",
	paramtype2 = "flowingliquid",
	light_source = core.LIGHT_MAX,
	walkable = false,
	pointable = false,
	diggable = false,
	buildable_to = true,
	is_ground_content = false,
	drowning = 1,
	damage_per_second = 4,
	liquidtype = "flowing",
	liquid_alternative_flowing = n("lava_flowing"),
	liquid_alternative_source = n("lava_source"),
	liquid_viscosity = 7,
	post_effect_color = {a = 192, r = 255, g = 64, b = 0},
	groups = {lava = 3, liquid = 1},
})

--------------------------------------------------------------------------------
-- Harita uretimi icin takma adlar
--------------------------------------------------------------------------------

core.register_alias("mapgen_stone", n("stone"))
core.register_alias("mapgen_water_source", n("water_source"))
core.register_alias("mapgen_river_water_source", n("river_water_source"))
core.register_alias("mapgen_lava_source", n("lava_source"))
core.register_alias("mapgen_cobble", n("cobble"))
core.register_alias("mapgen_dirt", n("dirt"))
core.register_alias("mapgen_dirt_with_grass", n("dirt_with_grass"))
core.register_alias("mapgen_sand", n("sand"))
core.register_alias("mapgen_tree", n("tree"))
core.register_alias("mapgen_leaves", n("leaves"))
core.register_alias("mapgen_apple", n("apple"))

--------------------------------------------------------------------------------
-- 12 biyom
--------------------------------------------------------------------------------

local function add_biome(name, top, filler, stone, heat, humidity, extra)
	local def = {
		name = name,
		node_top = n(top),
		depth_top = 1,
		node_filler = n(filler),
		depth_filler = 3,
		node_stone = n(stone),
		node_water = n("water_source"),
		node_river_water = n("river_water_source"),
		node_riverbed = n("sand"),
		depth_riverbed = 2,
		node_dungeon = n("brick"),
		node_cave_liquid = "air",
		y_min = -31000,
		y_max = 31000,
		heat_point = heat,
		humidity_point = humidity,
	}
	if extra then
		for key, value in pairs(extra) do
			def[key] = value
		end
	end
	core.register_biome(def)
end

add_biome("bv_forest", "dirt_with_grass", "dirt", "stone", 50, 70)
add_biome("bv_desert", "sand", "sand", "stone", 82, 10)
add_biome("bv_tundra", "dirt_with_snow", "dirt", "stone", 5, 40)
add_biome("bv_jungle", "dirt_with_grass", "dirt", "stone", 76, 92)
add_biome("bv_savanna", "dirt_with_grass", "dirt", "stone", 66, 32)
add_biome("bv_taiga", "dirt_with_snow", "dirt", "stone", 18, 62)
add_biome("bv_swamp", "dirt_with_grass", "dirt", "stone", 60, 88)
add_biome("bv_rockland", "stone", "stone", "stone", 44, 20)
add_biome("bv_volcanic", "cobble", "stone", "obsidian", 95, 12,
	{node_cave_liquid = n("lava_source")})
add_biome("bv_crystal_valley", "dirt_with_grass", "stone", "stone", 38, 55)
add_biome("bv_coast", "sand", "dirt", "stone", 52, 50,
	{y_min = -8, y_max = 5, vertical_blend = 4})
add_biome("bv_highlands", "stone", "stone", "cobble", 30, 45,
	{y_min = 45, y_max = 31000, vertical_blend = 8})

--------------------------------------------------------------------------------
-- Cevherler
--------------------------------------------------------------------------------

local function add_ore(ore, clusternum, clustersize, y_min, y_max)
	core.register_ore({
		ore_type = "scatter",
		ore = n(ore),
		wherein = {n("stone"), n("cobble"), n("obsidian")},
		clusternum = clusternum,
		clustersize = clustersize,
		y_min = y_min,
		y_max = y_max,
	})
end

add_ore("coal_ore", 10, 7, -80, 90)
add_ore("iron_ore", 6, 5, -90, 70)
add_ore("gold_ore", 3, 4, -100, 10)
add_ore("diamond_ore", 2, 3, -120, -10)

--------------------------------------------------------------------------------
-- Agac ve bitki uretimi
--------------------------------------------------------------------------------

local tree_data = {}
for z = 1, 5 do
	for y = 1, 5 do
		for x = 1, 5 do
			local node_name = "air"
			if x == 3 and z == 3 and y <= 4 then
				node_name = n("tree")
			elseif y >= 4 and (math.abs(x - 3) + math.abs(z - 3)) <= 2 then
				node_name = n("leaves")
			elseif y == 5 and math.abs(x - 3) <= 1 and math.abs(z - 3) <= 1 then
				node_name = n("leaves")
			elseif y == 3 and x == 3 and z == 2 then
				node_name = n("apple")
			end
			tree_data[#tree_data + 1] = {
				name = node_name,
				force_place = node_name ~= "air",
			}
		end
	end
end

core.register_schematic({
	name = n("tree_schematic"),
	size = {x = 5, y = 5, z = 5},
	data = tree_data,
})

core.register_decoration({
	name = n("tree_deco"),
	deco_type = "schematic",
	schematic = n("tree_schematic"),
	place_on = {n("dirt_with_grass"), n("dirt_with_snow")},
	sidelen = 16,
	fill_ratio = 0.012,
	y_min = 1,
	y_max = 100,
	flags = "place_center_x,place_center_z,force_placement",
})

core.register_decoration({
	name = n("grass_deco"),
	deco_type = "simple",
	decoration = n("grass"),
	place_on = {n("dirt_with_grass")},
	sidelen = 16,
	fill_ratio = 0.05,
	y_min = 1,
	y_max = 80,
})

--------------------------------------------------------------------------------
-- Malzemeler
--------------------------------------------------------------------------------

reg_item("stick", {
	description = "Cubuk",
	inventory_image = "bv_stick.png",
	wield_image = "bv_stick.png",
})

reg_item("coal_lump", {
	description = "Komur Parcasi",
	inventory_image = "bv_coal_lump.png",
	wield_image = "bv_coal_lump.png",
})

reg_item("iron_ingot", {
	description = "Demir Kub",
	inventory_image = "bv_iron_ingot.png",
	wield_image = "bv_iron_ingot.png",
})

reg_item("gold_ingot", {
	description = "Altin Kub",
	inventory_image = "bv_gold_ingot.png",
	wield_image = "bv_gold_ingot.png",
})

reg_item("diamond", {
	description = "Elmas",
	inventory_image = "bv_diamond.png",
	wield_image = "bv_diamond.png",
})

--------------------------------------------------------------------------------
-- 7 karakter karti (Godot tarafindaki kadro ile ayni)
--------------------------------------------------------------------------------

local characters = {
	{"inferno", "INFERNO - Alevin Oglu", "Can 125 | Hiz 5.6 | Hasar 24 | Alev kilici"},
	{"frost", "FROST - Buzun Muhafizi", "Can 110 | Hiz 5.2 | Hasar 21 | Buz kilici"},
	{"shadow", "SHADOW - Gecenin Golgesi", "Can 95 | Hiz 6.6 | Hasar 26 | Gizlilik"},
	{"titan", "TITAN - Demir Yumrugu", "Can 190 | Hiz 4.2 | Hasar 38 | Ceki"},
	{"ranger", "RANGER - Ormanin Yayi", "Can 105 | Hiz 5.8 | Hasar 22 | Yay"},
	{"builder", "BUILDER - Usta Insaci", "Can 130 | Hiz 5.0 | Hasar 18 | Kazma"},
	{"kizilzirh", "KIZILZIRH - Kirinmis Zirhin Muhafizi", "Can 145 | Hiz 5.0 | Hasar 28 | Alev mizragi"},
}

for _, char in ipairs(characters) do
	reg_item("char_" .. char[1], {
		description = char[2] .. "\n" .. char[3],
		inventory_image = "bv_char_" .. char[1] .. ".png",
		wield_image = "bv_char_" .. char[1] .. ".png",
	})
end

--------------------------------------------------------------------------------
-- Aletler
--------------------------------------------------------------------------------

local function tool_capabilities(interval, groupcaps, extra_damage)
	return {
		full_punch_interval = interval,
		max_drop_level = 1,
		groupcaps = groupcaps,
		damage_groups = {fleshy = extra_damage},
	}
end

core.register_tool(n("sword"), {
	description = "BLOCKVERSE Kilici\nHasar: 28",
	inventory_image = "bv_sword.png",
	wield_image = "bv_sword.png",
	tool_capabilities = tool_capabilities(0.55,
		{
			snappy = {times = {[1] = 1.6, [2] = 0.7, [3] = 0.25}, uses = 140, maxlevel = 2},
			choppy = {times = {[2] = 1.6, [3] = 0.8}, uses = 140, maxlevel = 1},
			crumbly = {times = {[2] = 1.2, [3] = 0.5}, uses = 140, maxlevel = 1},
		}, 28),
})

core.register_tool(n("pickaxe"), {
	description = "BLOCKVERSE Kazmasi",
	inventory_image = "bv_pickaxe.png",
	wield_image = "bv_pickaxe.png",
	tool_capabilities = tool_capabilities(0.75,
		{
			cracky = {times = {[1] = 2.6, [2] = 1.1, [3] = 0.5}, uses = 180, maxlevel = 2},
			crumbly = {times = {[2] = 0.9, [3] = 0.4}, uses = 180, maxlevel = 1},
		}, 5),
})

core.register_tool(n("axe"), {
	description = "BLOCKVERSE Baltasi",
	inventory_image = "bv_axe.png",
	wield_image = "bv_axe.png",
	tool_capabilities = tool_capabilities(0.85,
		{
			choppy = {times = {[1] = 2.2, [2] = 0.9, [3] = 0.4}, uses = 150, maxlevel = 2},
			snappy = {times = {[2] = 1.2, [3] = 0.5}, uses = 150, maxlevel = 1},
		}, 7),
})

core.register_tool(n("shovel"), {
	description = "BLOCKVERSE Küregi",
	inventory_image = "bv_shovel.png",
	wield_image = "bv_shovel.png",
	tool_capabilities = tool_capabilities(0.65,
		{
			crumbly = {times = {[1] = 1.4, [2] = 0.6, [3] = 0.25}, uses = 160, maxlevel = 2},
		}, 3),
})

--------------------------------------------------------------------------------
-- Uretim tarifleri
--------------------------------------------------------------------------------

core.register_craft({
	output = n("stick") .. " 4",
	recipe = {{n("tree")}},
})

core.register_craft({
	output = n("torch") .. " 6",
	recipe = {
		{n("coal_lump")},
		{n("stick")},
	},
})

core.register_craft({
	type = "cooking",
	recipe = n("iron_ore"),
	output = n("iron_ingot"),
	cooktime = 8,
})

core.register_craft({
	type = "cooking",
	recipe = n("gold_ore"),
	output = n("gold_ingot"),
	cooktime = 8,
})

core.register_craft({
	output = n("sword"),
	recipe = {
		{n("iron_ingot"), n("iron_ingot")},
		{"", n("stick"), ""},
		{"", n("stick"), ""},
	},
})

core.register_craft({
	output = n("pickaxe"),
	recipe = {
		{n("iron_ingot"), n("iron_ingot"), n("iron_ingot")},
		{"", n("stick"), ""},
		{"", n("stick"), ""},
	},
})

core.register_craft({
	output = n("axe"),
	recipe = {
		{n("iron_ingot"), n("iron_ingot")},
		{n("iron_ingot"), n("stick")},
		{"", n("stick")},
	},
})

core.register_craft({
	output = n("shovel"),
	recipe = {
		{n("iron_ingot")},
		{n("stick")},
		{n("stick")},
	},
})

core.register_craft({
	output = n("brick") .. " 4",
	recipe = {
		{n("cobble"), n("cobble")},
		{n("cobble"), n("cobble")},
	},
})

core.register_craft({
	output = n("diamond") .. " 9",
	recipe = {{n("diamond_ore")}},
})

--------------------------------------------------------------------------------
-- Baslangic paketi ve bilgi komutu
--------------------------------------------------------------------------------

core.register_on_newplayer(function(player)
	local inv = player:get_inventory()
	inv:add_item("main", n("sword"))
	inv:add_item("main", n("pickaxe"))
	inv:add_item("main", n("axe"))
	inv:add_item("main", n("torch") .. " 20")
	inv:add_item("main", n("dirt_with_grass") .. " 32")
	for _, char in ipairs(characters) do
		inv:add_item("main", n("char_" .. char[1]))
	end
end)

core.register_chatcommand("blockverse", {
	description = "BLOCKVERSE bilgisi",
	func = function(player_name)
		return true, "Kagan_RobCraft / BLOCKVERSE: 12 biyom, 7 karakter, kilic ve madencilik. " ..
			"Karanlikta mesale kullanin; demir cevherini f urunda ingota cevirin."
	end,
})

core.log("action", "[BLOCKVERSE] Kagan_RobCraft game mod loaded: 12 biomes, 7 characters.")
