unused_args = false
allow_defined_top = true

read_globals = { -- Read only, writing to them generates a warning
    "string", "table", "DIR_DELIM", "math",
	"minetest", "core",
}

exclude_files = {".luacheckrc"}

files["mods/aom_core/aom_inventory"] = {
    globals = {"aom_inventory"},
    read_globals = {
        -- optional dependencies in mod.conf
        "aom_vars", "aom_tcraft", "aom_settings", "aom_bform", "itemextensions",
        -- optional in code (with check of exitence)
        "aom_gamemodes"
    }
}
