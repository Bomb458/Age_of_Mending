

function pmb_entity_api.move_toward_player(self)
end

function pmb_entity_api.rotate_to_target(self)
    if not self._pmb_target then return false end
    local pos = self.object:get_pos()
    local tpos = self._pmb_target:get_pos()
    if not tpos then return false end
    local dir = vector.direction(pos, tpos)
    local yaw = minetest.dir_to_yaw(dir)
    self.object:set_yaw(yaw+3.14)
end

function pmb_entity_api.rotate_to_path(self)
    local tpos
    if self._pmb_path then tpos = self._pmb_path[#self._pmb_path]
    elseif self._pmb_to_pos then tpos = self._pmb_to_pos end
    if not tpos then return false end

    local pos = self.object:get_pos()
    local dir = vector.direction(pos, tpos)
    local yaw = minetest.dir_to_yaw(dir)
    self.object:set_yaw(yaw+3.14)
end


