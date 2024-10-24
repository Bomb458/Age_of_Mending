# Compatibility Lib
Provides a way to prevent obtuse back compat conditions. The intent is to have backwards compatibility be handled automatically, so you only ever need to use the "most up to date" form of something, but retain backwards compatibility, without having to put your own logic inline in your code.

## How
Each function figures out how to do the thing you need to do. The most up to date version of a function is used as the name and format of each function under the `COMPAT` namespace. That is, `set_bone_override` was added to deprecate `set_bone_position` so the function to perform this process is called `COMPAT.set_bone_override`.

## Goals
In order of scope importance.
1. cover all deprecated core.*() function calls so that no deprecation warnings are ever shown if a developer keeps using the latest Luanti / Minetest version
2. provide a way to track mod and game versions numerically, similar to `proto_max`
3. provide an equivalence table of "item in game A == item in game B" so that crafting recipes could be made compatible
4. provide the same, but for texture names
