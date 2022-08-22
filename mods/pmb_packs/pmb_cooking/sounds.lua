

function pmb_cooking.do_fire_sound(pos, node)
  local index = tostring(pos)
  if (not fire_sounds[index]) or fire_sounds[index].timer > 10 then
    fire_sounds[index] = {handle = 0, timer = 0}
    fire_sounds[index].handle = minetest.sound_play('pmb_fire_cc0', {
      pos = pos,
      max_hear_distance = 5,
      gain = 0.3,
    })
  end
end
function pmb_cooking.stop_fire_sound(pos, node)
  local index = tostring(pos)
  if fire_sounds[index]
  and fire_sounds[index].handle then
    minetest.sound_stop(fire_sounds[index].handle)
  end
  fire_sounds[index] = nil
end
-- ABM for playing fire sounds
minetest.register_abm({
  nodenames = {'pmb_cooking:fire_pit_active'},
  interval = 1.0,
  chance = 3,
  action = pmb_cooking.do_fire_sound,
})

function pmb_cooking.fire_sound_step(dtime)
  for index, sound in pairs(fire_sounds) do
    sound.timer = sound.timer + dtime
    if sound.timer > 10 then
      sound = nil
    end
  end
end

minetest.register_globalstep(pmb_cooking.fire_sound_step)
