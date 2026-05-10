local mp_pointing = false

local function StartPointing()
    local ped = PlayerPedId()

    if mp_pointing or not IsPedOnFoot(ped) then
        return
    end

    RequestAnimDict("anim@mp_point")

    while not HasAnimDictLoaded("anim@mp_point") do
        Wait(0)
    end

    SetPedCurrentWeaponVisible(ped, false, true, true, true)
    SetPedConfigFlag(ped, 36, true)

    Citizen.InvokeNative(
        0x2D537BA194896636,
        ped,
        "task_mp_pointing",
        0.5,
        0,
        "anim@mp_point",
        24
    )

    RemoveAnimDict("anim@mp_point")

    mp_pointing = true
end

local function StopPointing()
    local ped = PlayerPedId()

    Citizen.InvokeNative(0xD01015C7316AE176, ped, "Stop")

    if not IsPedInjured(ped) then
        ClearPedSecondaryTask(ped)
    end

    if not IsPedInAnyVehicle(ped, true) then
        SetPedCurrentWeaponVisible(ped, true, true, true, true)
    end

    SetPedConfigFlag(ped, 36, false)

    ClearPedSecondaryTask(ped)

    mp_pointing = false
end

if Config.HoldMode then
    RegisterCommand("+point", function()
        StartPointing()
    end, false)

    RegisterCommand("-point", function()
        StopPointing()
    end, false)

    RegisterKeyMapping(
        "+point",
        "Pointing Finger",
        "keyboard",
        Config.PointKey
    )
else
    RegisterCommand("point", function()
        if mp_pointing then
            StopPointing()
        else
            StartPointing()
        end
    end, false)

    RegisterKeyMapping(
        "point",
        "Toggle Pointing",
        "keyboard",
        Config.PointKey
    )
end

CreateThread(function()
    while true do
        Wait(0)

        local ped = PlayerPedId()

        if mp_pointing then
            if not IsPedOnFoot(ped) then
                StopPointing()
            else
                local camPitch = GetGameplayCamRelativePitch()

                if camPitch < -70.0 then
                    camPitch = -70.0
                elseif camPitch > 42.0 then
                    camPitch = 42.0
                end

                camPitch = (camPitch + 70.0) / 112.0

                local camHeading = GetGameplayCamRelativeHeading()

                local cosCamHeading = Cos(camHeading)
                local sinCamHeading = Sin(camHeading)

                if camHeading < -180.0 then
                    camHeading = -180.0
                elseif camHeading > 180.0 then
                    camHeading = 180.0
                end

                camHeading = (camHeading + 180.0) / 360.0

                local coords = GetOffsetFromEntityInWorldCoords(
                    ped,
                    (cosCamHeading * -0.2) - (sinCamHeading * (0.4 * camHeading + 0.3)),
                    (sinCamHeading * -0.2) + (cosCamHeading * (0.4 * camHeading + 0.3)),
                    0.6
                )

                local ray = Cast_3dRayPointToPoint(
                    coords.x,
                    coords.y,
                    coords.z - 0.2,
                    coords.x,
                    coords.y,
                    coords.z + 0.2,
                    0.4,
                    95,
                    ped,
                    7
                )

                local _, blocked = GetRaycastResult(ray)

                Citizen.InvokeNative(0xD5BB4025AE449A4E, ped, "Pitch", camPitch)

                Citizen.InvokeNative(
                    0xD5BB4025AE449A4E,
                    ped,
                    "Heading",
                    camHeading * -1.0 + 1.0
                )

                Citizen.InvokeNative(
                    0xB0A6CFD2C69C1088,
                    ped,
                    "isBlocked",
                    blocked
                )

                Citizen.InvokeNative(
                    0xB0A6CFD2C69C1088,
                    ped,
                    "isFirstPerson",
                    Citizen.InvokeNative(
                        0xEE778F8C7E1142E2,
                        Citizen.InvokeNative(0x19CAFA3C87F7C2FF)
                    ) == 4
                )
            end
        end
    end
end)