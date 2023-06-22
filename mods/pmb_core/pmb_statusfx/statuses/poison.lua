local r = {
    on_apply_player = function(object, count, meta)
        meta.next_time = meta.time - 3
        return false -- true to prevent apply
    end,
    on_remove_player = function(object, count, meta)
        return false -- true to prevent remove
    end,
    on_timeout_player = function(object, count, meta)
        return false -- true to reset timer
    end,
    on_step_player = function(object, count, meta, dtime)
        if meta.next_time and meta.next_time < meta.time - 3 then
            meta.next_time = meta.time - 3
        end
        if meta.next_time and meta.time < meta.next_time then
            meta.next_time = meta.next_time - 3
            object:punch(object, 1, {
                full_punch_interval = 1,
                damage_groups={
                    poison = 1,
            }}, vector.new(
                math.random() * 2 - 1,
                0.5,
                math.random() * 2 - 1
            ))
        end
        return false -- true to remove
    end,
    ----
    on_apply_object = function(object, count, meta)
        meta.next_time = meta.time - 1
        return false -- true to prevent apply
    end,
    on_remove_object = function(object, count, meta)
        return false -- true to prevent remove
    end,
    on_timeout_object = function(object, count, meta)
        return false -- true to reset timer
    end,
    on_step_object = function(object, count, meta, dtime)
        if meta.next_time and meta.next_time < meta.time - 1 then
            meta.next_time = meta.time - 1
        end
        if meta.next_time and meta.time < meta.next_time then
            meta.next_time = meta.next_time - 1
            object:punch(object, 1, {
                full_punch_interval = 1,
                damage_groups={
                    poison = 6,
            }}, vector.new(
                math.random() * 2 - 1,
                0.5,
                math.random() * 2 - 1
            ))
        end
        return false -- true to remove
    end,
}

pmb_statusfx.register_status("poison", {
    ----
    fx_allow_player = true,
    fx_allow_object = true,
    -- if true, counts down one stack then the next, rather than all of them, allows stacking time up infinitely
    fx_only_tick_once = false,
    fx_only_apply_once = true,
    fx_timeout_individual = false,
    ----
    on_apply_player = r.on_apply_player,
    on_remove_player = r.on_remove_player,
    on_timeout_player = r.on_timeout_player,
    on_step_player = r.on_step_player,
    ----
    on_apply_object = r.on_apply_object,
    on_remove_object = r.on_remove_object,
    on_timeout_object = r.on_timeout_object,
    on_step_object = r.on_step_object,
    ----
    hud = pmb_statusfx.hud.make_effect("pmb_status_poison.png")
    ----
})
