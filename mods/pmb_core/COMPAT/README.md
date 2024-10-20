# `COMPAT`
Provides a way to prevent obtuse back compat conditions.

## How
Each function figures out how to do the thing you need to do. The most up to date version of a function is used as the name and format of each function under the `COMPAT` namespace. That is, `set_bone_override` was added to deprecate `set_bone_position` so the function to perform this process is called `COMPAT.set_bone_override`.
