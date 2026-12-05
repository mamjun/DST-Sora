--[[
授权级别:参考级
Copyright 2022 [FL]。此产品仅授权在 Steam 和WeGame平台指定账户下，
Steam平台：MySora 模组ID：workshop-1638724235
WeGame平台: 穹の空 模组ID：workshop-2199027653598519351
禁止一切搬运！二次发布！自用！尤其是自用!
禁止一切搬运！二次发布！自用！尤其是自用!
禁止一切搬运！二次发布！自用！尤其是自用!

基于本mod的patch包 补丁包等 在以下情况下被允许：
1，原则上允许patch和补丁，但是请最好和我打声招呼。
2, patch包 补丁包浏览权限 请优先选择成“不公开” 或者 “仅好友可见”
3，禁止修改经验、进食、皮肤、热更相关内容。
4，本人保留要求相关patch、补丁包下架和做出反制的权利 。
5，之后会有详细的说明放置于mod根目录下的 ReadMe.txt文件，会提供更详细的说明和示例。


声明：本MOD所有内容不用于盈利，且拒绝接受捐赠、红包等行为。

对moder:
授权声明：
1,本mod内源码会严格分为'参考级'和'开放级',我会在源码内标明。
其中'参考级'允许作为参考,可以按照我的思路自行编写其他逻辑,但是禁止直接复制粘贴.
'开放级'允许直接复制粘贴后使用,并允许根据自己的需要进行修改,
但是我期望尽量减少修改以保证兼容和后续更新带来的麻烦,如果有功能改动可以和我沟通进行合并。
未标明的文件，默认授权级别为'参考级'。
2,本mod内贴图、动画相关文件禁止挪用,毕竟这是我自己花钱买的.
3,严禁直接修改本mod内文件后二次发布。
4,从本mod内提前的源码请保留版权信息,并且禁止加密、混淆。 
如确实需要加密以保护其他文件,请额外放置一份 后缀为.lua.src 或者.txt的源代码。
]]
local function equip_butterfly(inst, owner)

    owner.AnimState:OverrideSymbol("swap_object", inst.skinname or inst.prefab, "swap_object")
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")
    if inst.swapfx then
        inst.swapfx:Remove()
        inst.swapfx = nil
    end
    inst.swapfx = SpawnPrefab(inst.prefab .. "_fx")
    inst.swapfx.entity:SetParent(owner.entity)
    inst.swapfx.entity:AddFollower()
    inst.swapfx.Follower:FollowSymbol(owner.GUID, "swap_object", 0, -260, 0)
end

local function unequip_butterfly(inst, owner)
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")
    if inst.swapfx then
        inst.swapfx:Remove()
        inst.swapfx = nil
    end
end

local function fxfn()
    local inst = CreateEntity()
    local trans = inst.entity:AddTransform()
    local anim = inst.entity:AddAnimState()
    MakeInventoryPhysics(inst)
    inst.entity:AddNetwork()
    inst.AnimState:SetSortOrder(3)
    inst:AddTag("FX")
    inst:AddTag("NOCLICK")
    inst:AddTag("NOBLOCK")
    anim:SetBank("sora_dieyu")
    anim:SetBuild("sora_dieyu")
    anim:PlayAnimation("swap_fx", true)
    if not TheWorld.ismastersim then
        return inst
    end
    return inst
end

local function update_insulation(inst)
    local owner = inst.components.inventoryitem:GetGrandOwner()
    if not (owner and owner.components.temperature) then
        return
    end
    local world_temp = TheWorld.state.temperature or 0
    local delta = owner.components.temperature.current - world_temp
    local insulation = inst.components.insulator
    if world_temp > 50 then
        insulation:SetSummer()
    elseif world_temp < 20 or delta < -5 then
        insulation:SetWinter()
    else
        insulation:SetSummer()
    end
end

local function unequip(inst, owner)
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")
end

local function make_parasol(name, display_name, description, options)
    local atlas = "images/inventoryimages/" .. name .. ".xml"
    local assets = SoraAPI.MakeAssetTable(name)
    if options.hand_build then
        table.insert(assets, Asset("ANIM", "anim/" .. options.hand_build .. ".zip"))
    end
    STRINGS.NAMES[name:upper()] = display_name
    STRINGS.CHARACTERS.GENERIC.DESCRIBE[name:upper()] = description

    local function equip(inst, owner)
        local build = inst.skinname or name
        local symbol = options.symbol or "swap_object"
        if options.hand_build and (build == name or build == "") then
            build = options.hand_build
            symbol = "swap_object"
        end
        owner.AnimState:OverrideSymbol("swap_object", build, symbol)
        owner.AnimState:Show("ARM_carry")
        owner.AnimState:Hide("ARM_normal")
    end

    local function fn()
        local inst = CreateEntity()
        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        MakeInventoryPhysics(inst)
        inst.entity:AddNetwork()
        inst:AddTag("waterproofer")
        inst:AddTag("meteor_protection")
        inst.AnimState:SetBank(name)
        inst.AnimState:SetBuild(name)
        inst.AnimState:PlayAnimation("idle", true)
        inst:AddTag("aquatic")
        inst:AddComponent("soratwoface")
        if not TheWorld.ismastersim then
            return inst
        end

        inst:AddComponent("inspectable")
        inst.components.inspectable:SetDescription(options.inspect or description)
        inst:AddComponent("inventoryitem")
        inst.components.inventoryitem.atlasname = atlas
        inst.components.inventoryitem.imagename = name
        inst:AddComponent("waterproofer")
        inst.components.waterproofer:SetEffectiveness(1)
        inst:AddComponent("equippable")
        inst.components.equippable:SetOnEquip(options.equip or equip)
        inst.components.equippable:SetOnUnequip(options.unequip or unequip)
        inst.components.equippable.walkspeedmult = 1.25
        inst.components.equippable.insulated = true
        inst:AddComponent("weapon")
        inst.components.weapon:SetDamage(17)
        inst.components.weapon:SetRange(1)
        inst:AddComponent("soraitem")
        inst.components.soraitem:SetBind(true)
        inst:AddComponent("soraitemcontrol")
        inst.components.soraitemcontrol.tags = {"sora_yingyu"}
        inst:AddComponent("insulator")
        inst.components.insulator:SetInsulation(240)
        inst:DoPeriodicTask(1, update_insulation)
        return inst
    end

    SoraAPI.MakeItemSkinDefaultImage(name, atlas, name)
    if options.register_skin then
        local skin = SoraAPI.MakeItemSkin(name, name, {
            name = display_name, atlas = atlas, image = name, build = name, bank = name,
            checkfn = SoraAPI.SoraSkinCheckFn, checkclientfn = SoraAPI.SoraSkinCheckClientFn,
            dontload = true,
        })
        skin.fn = fn
        skin.is_skin = false
        skin.assets = assets
        return skin
    end
    return Prefab(name, fn, assets)
end

local butterfly = make_parasol("sora_dieyu", "蝶雨", "锦瑟无端五十弦，一弦一柱思华年.\n庄生晓梦迷蝴蝶，望帝春心托杜鹃.\n沧海月明珠有泪，蓝田日暖玉生烟.\n此情可待成追忆？只是当时已惘然.", {
    equip = equip_butterfly, unequip = unequip_butterfly,
})
local butterfly_fx = Prefab("sora_dieyu_fx", fxfn, butterfly.assets)
local prayer = make_parasol("sora_qiyu", "祈雨", "修理雨伞~修理雨伞~修理雨伞~", {
    symbol = "sora_qiyu", hand_build = "sora_qiyu_hand", register_skin = true,
})
local cherry = make_parasol("sora_yingyu", "樱雨", "樱花落下的速度是5厘米", {
    symbol = "sora_yingyu", inspect = [[跟我一起学"樱雨"]],
})
local bell = make_parasol("sora_lingyu", "铃雨", "雨落在花瓣上，两颗小星星也跟着轻轻摇。", {})
local cat = make_parasol("sora_miaoyu", "喵雨", "两只爪子搭着伞沿，连雨天也要探头看看。", {})

return prayer, cherry, butterfly, butterfly_fx, bell, cat
