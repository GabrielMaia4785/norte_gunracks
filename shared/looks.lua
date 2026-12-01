-- norte_gunracks — what a weapon looks like (shared)
--
-- From a gunny weapon's metadata, only what shows outside the hand: the mounted attachments ({ [slot] = item }), the
-- loaded magazine and the tint. Everything else (serial, rounds) stays on the server.

---@return table|nil attachments, string|nil magazine, integer|nil tint
function GunRacks.WeaponLooks(metadata)
    if type(metadata) ~= 'table' then return nil, nil, nil end
    local attachments
    if type(metadata.attachments) == 'table' then
        for category, item in pairs(metadata.attachments) do
            if type(category) == 'string' and type(item) == 'string' then
                attachments = attachments or {}
                attachments[category] = item
            end
        end
    end
    local mag = type(metadata.magazine) == 'table' and metadata.magazine.item or nil
    local tint = math.tointeger(tonumber(metadata.tint))
    return attachments, type(mag) == 'string' and mag or nil, tint
end
