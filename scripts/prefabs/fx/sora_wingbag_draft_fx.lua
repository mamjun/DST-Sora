local function MakeWingFx(name, build, assets, animation, direction, source_frame, source_frame_end)
    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddFollower()
        inst.entity:AddNetwork()

        inst.Transform:SetNoFaced()
        inst.AnimState:SetBank(build)
        inst.AnimState:SetBuild(build)
        inst.AnimState:PlayAnimation(animation, true)
        inst.AnimState:SetFinalOffset(1)

        inst:AddTag("FX")
        inst:AddTag("NOCLICK")
        inst:AddTag("NOBLOCK")
        inst:AddComponent("highlightchild")

        inst.wing_direction = direction
        inst.wing_source_frame = source_frame
        inst.wing_source_frame_end = source_frame_end

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end

        inst:AddComponent("colouradder")
        inst.persists = false

        return inst
    end

    return Prefab(name, fn, assets)
end

local prefabs = {}
local function AddWingFxSet(prefix, build, archive)
    local assets = { Asset("ANIM", archive) }
    local function AddDirection(direction, animation, first_frame, last_frame)
        table.insert(prefabs, MakeWingFx(prefix .. direction .. "_fx", build, assets,
            animation, direction, first_frame, last_frame))
    end
    AddDirection("front", "idle_loop_1", 9)
    AddDirection("side", "idle_loop_2", 10)
    AddDirection("back", "idle_loop_3", 6, 8)
    AddDirection("back_alt2", "idle_loop_3", 11)
end

AddWingFxSet("sora_wingbag_draft_", "sorabag_jrxy", "anim/sora_jrxy.zip")
AddWingFxSet("sorabag_xtyh_", "sorabag_xtyh", "anim/sorabag_xtyh.zip")
return unpack(prefabs)
