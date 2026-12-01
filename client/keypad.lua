-- norte_gunracks — the safe keypad (client)
--
-- The code is typed on the keypad of the door model (nr_gunsafe_door): the camera moves to the panel, the cursor
-- shows, and the player clicks the keys of the model itself. The digits appear on the keypad's green screen.
-- * clears, # confirms, Backspace or right click leave.
--
-- The keys are measured on the nr_gr_keypad texture (256 x 256) and placed in door space through each safe's keypad
-- rectangle (Config.Keypads in config.lua).

GunRacks.Keypad = {}

local Code = Config.Code

local KEYS = { '1', '2', '3', '4', '5', '6', '7', '8', '9', '*', '0', '#' }
local CLICK, BACK, RIGHT = 24, 177, 25   -- left mouse, Backspace, right mouse

--- A texture point (px, py, top to bottom) in the space of keypad `kp`'s door.
local function texToLocal(kp, px, py)
    local x = kp.min.x + (px / 256.0) * (kp.max.x - kp.min.x)
    local z = kp.max.y - (py / 256.0) * (kp.max.y - kp.min.y)
    return x, kp.y - 0.001, z
end

--- The 12 keys of a keypad (centre and half width/height in door space) and the green screen's point.
local layouts = {}
local function layoutOf(kp)
    if layouts[kp] then return layouts[kp] end
    local buttons = {}
    for i, label in ipairs(KEYS) do
        local r, c = (i - 1) // 3, (i - 1) % 3
        local x0, y0 = 46 + c * 58, 90 + r * 40
        local cx, cy, cz = texToLocal(kp, x0 + 23, y0 + 16)
        local ex, _, ez = texToLocal(kp, x0 + 46, y0)
        buttons[i] = { label = label, x = cx, y = cy, z = cz, hx = ex - cx, hz = ez - cz }
    end
    local lx, ly, lz = texToLocal(kp, 128, 38)
    layouts[kp] = { buttons = buttons, lcd = { lx, ly, lz } }
    return layouts[kp]
end

local function world(door, x, y, z)
    return GetOffsetFromEntityInWorldCoords(door, x, y, z)
end

--- A key's rectangle on screen: centre and half sizes (0..1), or nil when off screen.
local function screenRect(door, b)
    local c = world(door, b.x, b.y, b.z)
    local e = world(door, b.x + b.hx, b.y, b.z + b.hz)
    local ok1, sx, sy = GetScreenCoordFromWorldCoord(c.x, c.y, c.z)
    local ok2, ex, ey = GetScreenCoordFromWorldCoord(e.x, e.y, e.z)
    if not ok1 or not ok2 then return nil end
    return sx, sy, math.abs(ex - sx), math.abs(ey - sy)
end

local function lcdText(door, kp, text, r, g, b)
    local l = layoutOf(kp).lcd
    local p = world(door, l[1], l[2], l[3])
    SetDrawOrigin(p.x, p.y, p.z, 0)
    SetTextFont(4)
    SetTextScale(0.0, kp.TextScale)
    SetTextColour(r, g, b, 235)
    SetTextCentre(true)
    SetTextDropshadow(0, 0, 0, 0, 0)
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(0.0, -0.012)
    ClearDrawOrigin()
end

local function startCam(door, kp)
    local from = world(door, kp.camera.x, kp.camera.y, kp.camera.z)
    local at = world(door, (kp.min.x + kp.max.x) / 2, kp.y, (kp.min.y + kp.max.y) / 2)
    local cam = CreateCamWithParams('DEFAULT_SCRIPTED_CAMERA', from.x, from.y, from.z, 0.0, 0.0, 0.0, kp.fov, false, 2)
    PointCamAtCoord(cam, at.x, at.y, at.z)
    SetCamActive(cam, true)
    RenderScriptCams(true, true, 500, true, false)
    return cam
end

local function stopCam(cam)
    RenderScriptCams(false, true, 500, true, false)
    DestroyCam(cam, false)
end

local running = false

function GunRacks.Keypad.IsOpen()
    return running
end

--- Opens the keypad on door `door`. `title` shows on screen before the first digit ('CODE', 'NEW CODE').
--- `submit(code)` runs on # and returns ok, why: with ok the keypad closes, otherwise it shows the error and clears.
--- Blocks until closed. Returns true if submit accepted.
---@param door integer
---@param kp table that door's keypad (Config.Keypads)
---@param title string
---@param submit fun(code: string): boolean, string|nil
---@return boolean
function GunRacks.Keypad.Run(door, kp, title, submit)
    if running or not door or not DoesEntityExist(door) or not kp then return false end
    running = true
    local buttons = layoutOf(kp).buttons
    local cam = startCam(door, kp)
    Whip.core:BlockControls('norte_gunracks_keypad', { all = true, mode = true })
    Whip.core:ShowText('[Click] Keys  |  [*] Clear  |  [#] Confirm  |  [Backspace] Leave',
        { position = 'bottom', icon = 'lock' })

    local typed = ''
    local flash = nil          -- { text, r, g, b, untilAt }
    local pressed = nil        -- { index, untilAt }
    local accepted = false
    Wait(500)                  -- let the camera arrive

    local function press(label)
        PlaySoundFrontend(-1, 'PIN_BUTTON', 'ATM_SOUNDS', true)
        if label == '*' then
            typed = ''
        elseif label == '#' then
            if #typed < Code.Min then
                flash = { text = ('%d TO %d'):format(Code.Min, Code.Max), r = 230, g = 160, b = 40, untilAt = GetGameTimer() + 1200 }
                return false
            end
            local ok, why = submit(typed)
            if ok then
                flash = { text = 'OK', r = 90, g = 230, b = 110, untilAt = GetGameTimer() + 600 }
                return true
            end
            flash = { text = 'ERROR', r = 235, g = 60, b = 50, untilAt = GetGameTimer() + 1400 }
            if why and why ~= 'Wrong code' then Whip.core:Notify(why, 'error') end
            typed = ''
        elseif #typed < Code.Max then
            typed = typed .. label
        end
        return false
    end

    while running do
        local now = GetGameTimer()
        if not DoesEntityExist(door) or IsEntityDead(PlayerPedId()) then break end
        SetMouseCursorActiveThisFrame()
        local mx = GetDisabledControlNormal(0, 239)
        local my = GetDisabledControlNormal(0, 240)

        local hover = nil
        for i, b in ipairs(buttons) do
            local sx, sy, hw, hh = screenRect(door, b)
            if sx then
                if math.abs(mx - sx) <= hw and math.abs(my - sy) <= hh then hover = i end
                local lit = pressed and pressed.index == i and now < pressed.untilAt
                if lit then
                    DrawRect(sx, sy, hw * 2, hh * 2, 120, 220, 140, 110)
                elseif hover == i then
                    DrawRect(sx, sy, hw * 2, hh * 2, 255, 255, 255, 60)
                end
            end
        end
        SetMouseCursorSprite(hover and 5 or 1)

        if flash and now < flash.untilAt then
            lcdText(door, kp, flash.text, flash.r, flash.g, flash.b)
        elseif flash and flash.text == 'OK' then
            accepted = true
            break
        else
            flash = nil
            lcdText(door, kp, typed ~= '' and typed or title, 120, 255, 150)
        end

        if not (flash and flash.text == 'OK') then
            if IsDisabledControlJustPressed(0, CLICK) and hover then
                pressed = { index = hover, untilAt = now + 150 }
                press(buttons[hover].label)
            end
            if IsDisabledControlJustPressed(0, BACK) or IsDisabledControlJustPressed(0, RIGHT) then break end
        end
        Wait(0)
    end

    Whip.core:HideText()
    Whip.core:UnblockControls('norte_gunracks_keypad')
    stopCam(cam)
    running = false
    return accepted
end

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() or not running then return end
    RenderScriptCams(false, false, 0, true, false)
end)
