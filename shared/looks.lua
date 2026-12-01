-- norte_gunracks — o que se vê de uma arma (os dois lados)
--
-- Dos metadados de uma arma do gunny, só o que se vê dela fora da mão: os acessórios montados ({ [encaixe] = item }),
-- o carregador que tem e a pintura. O resto (série, balas) não sai do servidor.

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
