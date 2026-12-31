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
]] --[[专属交互
]] --
SoraAPI.ChestData = {}
local cmp
local json = SoraAPI.json
local orderData = {}
local allchest = {}
--[[prefab = {
    inst = {
        control = {},
        container = {},
        data = {
            updated = {},    --需要更新多少次 
            update = {},
        }
    }
    }
    ]]
-- function D_C()
--     local a = SpawnPrefab("log") a.components.sorachestmanager = TheWorld.components.sorachestmanager  c_select(a)
-- end

local map = {}
map['antliontrinket'] = 'trinket'
map['boards'] = 'log'
map['charcoal'] = 'log'
map['twigs'] = 'cutgrass'
map['rope'] = 'cutgrass'
map['cutstone'] = 'rocks'
map['gears'] = 'rocks'
map['nitre'] = 'goldnugget'
map['flint'] = 'goldnugget'
map['papyrus'] = 'cutreeds'
map['waxpaper'] = 'cutreeds'
map['myth_coin_box'] = 'myth_coin'
map['thulecite_pieces'] = 'thulecite'

map['marblebean'] = 'marble'

map['moonrocknugget'] = 'moonglass'
map['siving_rocks'] = 'moonglass'

map['bluegem'] = 'redgem'
map['purplegem'] = 'redgem'

map['yellowgem'] = 'orangegem'
map['greengem'] = 'orangegem'

map['guano'] = 'poop'
map['spoiled_food'] = 'poop'
map['rottenegg'] = 'poop'

map['livinglog'] = 'nightmarefuel'

map['feather_crow'] = "feather"
map['feather_robin'] = "feather"
map['feather_robin_winter'] = "feather"
map['feather_canary'] = "feather"
map['goose_feather'] = "feather"
map['malbatross_feathered_weave'] = "feather"
map['malbatross_feather'] = "feather"

map['killerbee'] = "bee"
map['trunk_summer'] = "trunk_winter"

map['blue_cap'] = "cap"
map['moon_cap'] = "cap"
map['red_cap'] = "cap"
map['green_cap'] = "cap"
map['albicans_cap'] = "cap"

map['steelwool'] = 'beefalowool'
map['goose_feather'] = 'beefalowool'

map['walrus_tusk'] = 'lightninggoathorn'
map['minotaurhorn'] = 'lightninggoathorn'

map['dreadstone'] = 'horrorfuel'
map['voidcloth'] = 'horrorfuel'

map['lunarplant_husk'] = 'purebrilliance'

map['bearger_fur'] = 'furtuft'

map['moonstorm_spark'] = 'moonglass_charged'

map['spidergland'] = 'silk'
map['spidereggsack'] = 'silk'

map['hh_remove_stone'] = 'hh_effect_tally'
map['hh_essence'] = 'hh_effect_tally'

map['snowball_item'] = 'ice'

map['houndstooth'] = 'boneshard'
map['stinger'] = 'boneshard'

map['royal_jelly'] = 'honey'
map['medal_withered_royaljelly'] = 'honey'

map['moon_tree_blossom'] = 'petals'
map['petals_evil'] = 'petals'

map['petals_orchid'] = 'petals_rose'
map['petals_lily'] = 'petals_rose'

map['dragon_scales'] = 'shroom_skin'
map['deerclops_eyeball'] = 'shroom_skin'

map['moonbutterflywings'] = 'butterflywings'

map['cactus_meat'] = 'cactus_flower'

map['tallbirdegg'] = 'bird_egg'

map['smallmeat'] = 'meat'

map['plantmeat'] = 'monstermeat'
map['batwing'] = 'monstermeat'

map['fishmeat_small'] = 'fishmeat'
map['barnacle'] = 'fishmeat'

map['froglegs'] = 'drumstick'

map['merm_scales'] = 'pigskin'
map['slurper_pelt'] = 'pigskin'

map['beeswax'] = 'honeycomb'

map['spider_warrior'] = 'spider'
map['spider_healer'] = 'spider'
map['spider_moon'] = 'spider'
map['spider_hider'] = 'spider'
map['spider_spitter'] = 'spider'
map['spider_water'] = 'spider'
map['spider_dropper'] = 'spider'

map['robin_winter'] = 'crow'
map['robin'] = 'crow'
map['canary'] = 'crow'
map['puffin'] = 'crow'

map['wobster_moonglass_land'] = 'wobster_sheller_land'

map['bird_mutant_spitter'] = 'bird_mutant'

map['eggplant'] = 'vegetables'
map['corn'] = 'vegetables'
map['onion'] = 'vegetables'
map['tomato'] = 'vegetables'
map['pepper'] = 'vegetables'
map['garlic'] = 'vegetables'
map['potato'] = 'vegetables'
map['carrot'] = 'vegetables'
map['asparagus'] = 'vegetables'
map['pumpkin'] = 'vegetables'
map['rock_avocado_fruit_ripe'] = 'vegetables'
map['kelp'] = 'vegetables'

map['berries'] = 'fruit'
map['watermelon'] = 'fruit'
map['dragonfruit'] = 'fruit'
map['pomegranate'] = 'fruit'
map['durian'] = 'fruit'
map['pineananas'] = 'fruit'
map['fig'] = 'fruit'
map['cave_banana'] = 'fruit'
map['berries_juicy'] = 'fruit'
map['wormlight_lesser'] = 'ancientfruit_nightvision'
map['wormlight'] = 'ancientfruit_nightvision'

map['medal_glommer_essence'] = 'glommerfuel'
map['glommerwings'] = 'glommerfuel'

map['medal_time_slider'] = 'medal_space_gem'

map['goatmilk'] = 'butter'
map['milkywhites'] = 'butter'

map['cutlichen'] = 'foliage'
map['succulent_picked'] = 'foliage'

map['slurtleslime'] = 'phlegm'

map['dug_lilybush'] = "cutted_lilybush"
map['dug_orchidbush'] = "cutted_orchidbush"
map['dug_rosebush'] = "cutted_rosebush"

map['ahandfulofwings'] = 'insectshell_l'

map['cookiecuttershell'] = 'slurtle_shellpieces'

map['medal_obsidian'] = 'medal_blue_obsidian'

map['dug_berrybush2'] = 'dug_berrybush'
map['dug_berrybush_juicy'] = 'dug_berrybush'

map['tillweed'] = 'forgetmelots'
map['firenettles'] = 'forgetmelots'

map['immortal_essence'] = 'immortal_fruit'
map['immortal_gem'] = 'immortal_fruit'

map['medal_space'] = 'medal_time_slider'

map['medal_spacetime_runes'] = 'medal_spacetime_potion'

map['medal_spacetime_snacks'] = 'medal_spacetime_lingshi'
map['medal_spacetime_snacks_packet'] = 'medal_spacetime_lingshi'

map['spore_small'] = 'spore_medium'
map['spore_tall'] = 'spore_medium'

map['security_pulse_cage_full'] = 'security_pulse_cage'
map['spoiled_fish_small'] = 'spoiled_fish'

for i = 1, 31 do
    map['trinket_' .. tostring(i)] = 'trinket'
end
for i = 32, 46 do
    map['trinket_' .. tostring(i)] = 'hallow_trinket'
end
local function FindPrefab() -- tools_1 tools_2 这样的自动合并
    for k, v in pairs(Prefabs) do
        if k and not map[k] then
            local p = k:match("^(.+)%D%d+$")
            if p then
                map[k] = p
            end
            if k:match("winter_ornament_boss") then
                map[k] = "winter_ornament_boss"
            elseif k:match("^medal_fruit_tree_.+_scion$") then
                map[k] = "medal_fruit_tree_scion"
            end

        end
    end
end
for k, v in pairs({"bfmt", "yzmn", "clzy", "rlsn", "clzx", "ygpy", "cbzh", "jyqy"}) do
    for ik, iv in pairs({"flower", "plume", "sands", "goblet", "circlet"}) do
        map[v .. "_" .. iv] = v
    end
end

local notdrop = {
    gift = 1,
    bundle = 1,
    redpouch = 1,
    redpouch_yotp = 1,
    wetpouch = 1,
    sora3packer = 1,
    sorapacker = 1
}
local cacheents = SoraAPI.LeakTableKV()
local updateents = SoraAPI.LeakTableKV()
local updatechests = SoraAPI.LeakTableKV()
local orangechests = SoraAPI.LeakTable()
local UpdateEnts
local overfullfn = function(chest, inst)
    return inst:HasTag("bird")
end
local function toprefab(prefab)
    return map[prefab] or prefab or "unknow prefab"
end
local function CanStack(a, b)
    return a and b and a.components.stackable and b.components.stackable and a.prefab == b.prefab and a.skinname ==
               b.skinname and not a.components.stackable:IsFull()
    -- body
end
local function CanDeployAnyWhere()
    return true
end
local blackmizhi = {
    dock_kit = 1

}
local function HeLiMiZhi(inst, doer, maxplant, container)

    local x, y, z = inst.Transform:GetWorldPosition()
    -- x, y, z = TheWorld.Map:GetTileCenterPoint(x+4, 0, z)
    x = x + 4
    local ents = TheSim:FindEntities(x, y, z, 1.5, nil,
        {"FX", "NOBLOCK", "NOCLICK", "player", "INLIMBO", "_inventoryitem"})
    local num = #ents
    local pos = Vector3(x, y, z)
    for k, n in pairs(container) do
        local item = inst.components.container:GetItemInSlot(n)
        if item and not blackmizhi[item.prefab] and item.components.deployable and not item.prefab:match("^turf_") and
            not (item.components.deployable.mode == DEPLOYMODE.TURF) then
            if num >= maxplant then
                return
            end
            inst.components.container.ignoreoverstacked = true
            item = inst.components.container:RemoveItem(item, true,true,true)
            inst.components.container.ignoreoverstacked = false
            if item.components.stackable then
                for i = 1, item.components.stackable.stacksize do
                    if num >= maxplant then
                        if item and item:IsValid() then
                            inst.components.container:GiveItem(item)
                        end
                        return
                    end
                    local one = item.components.stackable:Get()
                    one.components.deployable.CanDeploy = CanDeployAnyWhere
                    one.components.deployable.IsDeployable = CanDeployAnyWhere
                    one.components.deployable:Deploy(pos, doer or inst)
                    num = num + 1
                end
            else
                num = num + 1
                item.components.deployable.CanDeploy = CanDeployAnyWhere
                item.components.deployable:Deploy(pos, doer or inst)
            end
        end
    end
end

local function catch(inst)
    if not inst:IsInLimbo() and not inst.components.scenariorunner and not inst:HasTag("decorationitem") and not inst:HasTag("outofreach") and
        inst.components.inventoryitem and not inst.components.inventoryitem.owner and
        (inst.components.health or inst:HasTag("smallcreature") or inst.components.inventoryitem.canbepickedup) and
        inst.components.inventoryitem.cangoincontainer and not inst.components.inventoryitem.canonlygoinpocket and
        not (inst.components.health and inst.components.health:IsDead()) and inst:IsValid() then
        return true
    end
    return false
end

local function TryPutToContainer(chest, ents, container, fn)
    if not next(ents) then
        return true
    end
    local i = {}
    local con = chest.components.container
    local pos = chest:GetPosition()
    local puted = {}
    for k, v in pairs(ents) do
        i[k.prefab] = 1
    end
    con.soragiving = true
    
    for k, v in pairs(ents) do
        local over = false
        --print("try put1",catch(k) ,not ( fn and not fn(chest, k)), fastdump(container) , fn)
        if catch(k) and not ( fn and not fn(chest, k)) then 
            local item = con:GetItemInSlot(container[i[k.prefab]])
            local findnil = nil
            if not CanStack(item, k) then    --不能堆就重新选位置
                for ii=1,#container do 
                    local it = con:GetItemInSlot(container[ii])
                    if CanStack(it,k) then 
                        item = it 
                        i[k.prefab]  = ii   --可以堆叠就堆到这儿
                        break
                    end
                    if not it and not findnil then 
                        findnil = ii
                    end
                end
            end
            if CanStack(item, k) then
                if item.components.inventoryitem ~= nil and item.components.inventoryitem.owner ~= nil then
                    item.components.inventoryitem.owner:PushEvent("gotnewitem", {
                        item = item,
                        slot = container[i[k.prefab]]
                    })
                end
                local ret = item.components.stackable:Put(k, pos)
                if not ret then
                    puted[k] = 1
                    over = true
                end
            elseif findnil then  --没有可以堆叠的 但是有空位置 
                i[k.prefab] = findnil
                k.components.inventoryitem:RemoveFromOwner(true,true)
                if k.components.knownlocations then -- 有家就忘了 
                    k.components.knownlocations:ForgetLocation("home")
                end
                if k.components.inventoryitem then
                    k.components.inventoryitem:OnPickup(chest)
                end
                con:GiveItem(k, container[i[k.prefab]], nil, true)
                puted[k] = 1
                over = true
            end
        end
    end
    for k, v in pairs(puted) do
        ents[k] = nil
    end
    con.soragiving = false
    if not next(ents) then
        return true
    end
end
local DayUpdate
local TryPut
local function AllChestDrop()
    for _, d in pairs(orderData) do
        for chest, data in pairs(allchest[d[1]] or {}) do
            if not data.notdayupdate then
                for index, c in pairs(data.c) do
                    for k, v in pairs(data.containers[index]) do
                        local item = chest.components.container:GetItemInSlot(v)
                        if item then
                            local p = toprefab(item.prefab)
                            if p ~= c and not notdrop[p] then
                                chest.components.container:DropItemBySlot(v)
                                item.SoraChestSkip = nil
                            end
                        end
                    end
                end
            end
        end
    end
end

local function ChestDrop(chest)
    if chest and chest.sorachestdata then
        local data = chest.sorachestdata
        for index, c in pairs(data.c) do
            for k, v in pairs(data.containers[index]) do
                local item = chest.components.container:GetItemInSlot(v)
                if item then
                    local p = toprefab(item.prefab)
                    if p ~= c and not notdrop[p] then
                        chest.components.container:DropItemBySlot(v)
                    end
                end
            end
        end
    end
end
local maxrange = TUNING.SORACHESTRANGE * TUNING.SORACHESTRANGE
if TUNING.SORACHESTRANGE > 2000 then
    function DayUpdate() -- 只负责收东西
        if cmp:IsStop() then
            return
        end
        TheWorld.components.sorachestmanager:UpdateAllChest()
        TheWorld.components.sorachestmanager.HasDayUpdate = true
        AllChestDrop()
        UpdateEnts()
        local topick = {}
        for ent, v in pairs(cacheents) do
            local p = toprefab(ent.prefab)
            if not topick[p] then
                topick[p] = {}
            end
            topick[p][ent] = 1
        end
        for _, d in pairs(orderData) do
            for chest, data in pairs(allchest[d[1]] or {}) do
                if not data.notdayupdate then
                    for index, c in pairs(data.c) do
                        if topick[c] then
                            TryPutToContainer(chest, topick[c], data.containers[index])
                        end
                    end
                end
            end
        end
    end
else

    function DayUpdate(inst, chest, container)
        if cmp:IsStop() then
            return
        end
        TheWorld.components.sorachestmanager:UpdateAllChest()
        TheWorld.components.sorachestmanager.HasDayUpdate = true
        AllChestDrop()
        UpdateEnts()
        local topick = {}
        for ent, v in pairs(cacheents) do
            local p = toprefab(ent.prefab)
            if not topick[p] then
                topick[p] = {}
            end
            topick[p][ent] = 1
        end
        for _, d in pairs(orderData) do
            for chest, data in pairs(allchest[d[1]] or {}) do
                if not data.notdayupdate then
                    for index, c in pairs(data.c) do
                        if topick[c] then
                            TryPutToContainer(chest, topick[c], data.containers[index], function(a, b)
                                return a:GetDistanceSqToInst(b) < maxrange
                            end)
                        end
                    end
                end
            end
        end
    end
end
local function MoveOverfullItems(chest, ents)
    if not next(ents) then
        return
    end
    local pos = chest:GetPosition()
    local first = true
    for item, v in pairs(ents) do
        if not overfullfn(chest, item) then
            if first then
                first = false
            else
                return
            end
        end
        if item.components.inventoryitem then
            item.components.inventoryitem:OnPickup(chest)
        end
        item.Transform:SetPosition(pos:Get())
        if item.components.knownlocations then -- 有家就忘了
            item.components.knownlocations:ForgetLocation("home")
        end
        if item.components.inventoryitem then
            item.components.inventoryitem:OnDropped(true)
        end
    end
end
local function GetItem(inst, data) -- 箱子收东西
    if cmp:IsStop() then
        return
    end
    UpdateEnts()

    local wanted = {}
    for _, prefab in pairs(data.c) do
        if prefab then
            wanted[prefab] = true
        end
    end
    if not next(wanted) then
        return
    end

    local buckets = {}
    for ent, v in pairs(cacheents) do
        local prefab = toprefab(ent.prefab)
        if wanted[prefab] and catch(ent) and
            (TUNING.SORACHESTRANGE > 2000 or inst:GetDistanceSqToInst(ent) < maxrange) then
            local bucket = buckets[prefab]
            if not bucket then
                bucket = {}
                buckets[prefab] = bucket
            end
            bucket[ent] = 1
        end
    end

    for k, prefab in pairs(data.c) do
        local bucket = prefab and buckets[prefab]
        if bucket then
            TryPutToContainer(inst, bucket, data.containers[k])
            if data.overfull then
                MoveOverfullItems(inst, bucket)
            end
        end
    end
end

local function GetData(inst)
    return allchest[inst.sorachesttype] and allchest[inst.sorachesttype][inst] and
               allchest[inst.sorachesttype][inst].data
end
local function OnChestRemove(chest)
    TheWorld.components.sorachestmanager:UnReg(chest)
    -- body
end
local updategem = {
    opalpreciousgem = 100,
    -- orangegem = 50,
    yellowgem = 60,
    purplegem = 60
}
local GemTask = {
    opalpreciousgem = function(inst, data, v)
        local con = inst.components.container
        local use = (v % 30) == 0
        for k, container in pairs(data.containers) do
            for ik, slot in pairs(container) do
                local it = con:GetItemInSlot(slot)
                if it then
                    if it.components.fueled and it.components.fueled:GetPercent() < 1 then
                        it.components.fueled:DoDelta(50)
                    end
                    if it.components.armor and not it.components.armor.indestructible and
                        it.components.armor:GetPercent() < 10 then
                        local rep = it.components.armor:GetPercent() < 1 and 0.1 or 0.01
                        rep = it.components.armor.maxcondition * rep
                        it.components.armor.condition = it.components.armor.condition + rep
                        it:PushEvent("percentusedchange", {
                            percent = it.components.armor:GetPercent()
                        })
                    end
                    if use and it.components.finiteuses and it.components.finiteuses:GetPercent() < 10 then
                        local peruse = math.ceil(it.components.finiteuses.total *
                                                     (it.components.finiteuses:GetPercent() < 1 and 0.2 or 0.02))
                        peruse = math.max(peruse, 1)
                        if peruse > 1 or ((v % 180) == 0) or it.components.finiteuses:GetPercent() < 1 then
                            it.components.finiteuses:Use(-peruse)
                        end
                    end
                end
            end
        end
    end,
    -- orangegem = function(inst, data, v)
    -- GetItem(inst, data)
    -- ChestDrop()
    -- end,
    yellowgem = function(inst, data, v)
        local pos = inst:GetPosition()
        local con = inst.components.container
        local ents = TheSim:FindEntities(pos.x, pos.y, pos.z, 30, {"sora2tree"})
        local ent = ents and ents[1]
        if not ent then
            return
        end
        for k, container in pairs(data.containers) do
            for ik, slot in pairs(container) do
                local it = con:GetItemInSlot(slot)
                if it and ik > 1 then
                    con.ignoreoverstacked = true
                    local item = con:RemoveItem(it, true)
                    con.ignoreoverstacked = false
                    ent.components.container:GiveItem(item)
                    if ent.components.container:IsFull() then
                        ent.components.soragift:GetItem()
                    end
                end
            end
        end
        if not ent.components.container:IsEmpty() then
            ent.components.soragift:GetItem()
        end
    end,

    purplegem = function(inst, data, v)
        if TUNING.SORATOCHESTGEM then
            return
        end
        local pos = inst:GetPosition()
        local con = inst.components.container
        for k, container in pairs(data.containers) do
            local full = true
            for ik, slot in pairs(container) do
                local it = con:GetItemInSlot(slot)
                if it then

                else
                    full = false
                end
            end
            if full then
                local gifts = {}
                local maxlevel = 1
                for ik, slot in pairs(container) do
                    local item = inst.components.container:GetItemInSlot(slot)
                    local level = SoraAPI.GetSoraPackLevel(item)
                    if item and ik > 1 and level < 30 then
                        con.ignoreoverstacked = true
                        local it = inst.components.container:RemoveItem(item, true)
                        con.ignoreoverstacked = false
                        table.insert(gifts, it)
                        maxlevel = math.max(maxlevel, level + 1)
                    end
                end
                if next(gifts) then
                    local gift = SpawnPrefab("sora3packer")
                    gift.components.unwrappable:WrapItems(gifts)
                    gift.sorapacklevel = maxlevel
                    for index, ent in pairs(gifts) do
                        if ent then
                            ent:Remove()
                        end
                    end
                    for index, newslot in pairs(container) do
                        if index > 1 then
                            local item = inst.components.container:GetItemInSlot(newslot)
                            if not item then
                                inst.components.container:GiveItem(gift, newslot)
                                gift = nil
                            end
                        end
                    end
                    if gift then
                        gift.Transform:SetPosition(pos:Get())
                        if gift.components.inventoryitem then
                            gift.components.inventoryitem:OnDropped(true)
                        end
                    end
                end
            end
        end
    end
}
local OrangeTaskTick = {}
for i = 1, 50 do
    local TickLevel = {false, false, false, false, false}
    table.insert(OrangeTaskTick, TickLevel)
    for level = 1, 5 do
        local LevelTick = math.ceil(50 / level / level)
        if i % LevelTick == 0 then
            OrangeTaskTick[i][level] = true
        end
    end
end
local OrangeCurrTick = 0
local function OrangeTask()
    OrangeCurrTick = (OrangeCurrTick % 50) + 1
    -- 统计需要更新的橙箱子
    if cmp:IsStop() then
        return
    end
    if not next(orangechests) then
        return
    end
    local needupdate = {}
    local priorities = {}
    local CurTick = OrangeTaskTick[OrangeCurrTick]
    for chest, data in pairs(orangechests) do
        local orangegem = data.gem.orangegem
        if CurTick[orangegem] then
            local priority = data.pri or 0
            for ci, cprefab in pairs(data.c) do
                local by_priority = needupdate[cprefab]
                if not by_priority then
                    by_priority = {}
                    needupdate[cprefab] = by_priority
                end
                local by_chest = by_priority[priority]
                if not by_chest then
                    by_chest = {}
                    by_priority[priority] = by_chest
                    priorities[priority] = true
                end
                local groups = by_chest[chest]
                if not groups then
                    groups = {}
                    by_chest[chest] = groups
                end
                table.insert(groups, ci)
            end
        end
    end
    -- 如果有更新 整理一下实体
    if not next(needupdate) then
        return
    end
    UpdateEnts()

    local ordered_priorities = {}
    for priority in pairs(priorities) do
        table.insert(ordered_priorities, priority)
    end
    table.sort(ordered_priorities, function(a, b)
        return a > b
    end)
    local range_filter = TUNING.SORACHESTRANGE < 2000 and function(a, b)
        return a:GetDistanceSqToInst(b) < maxrange
    end

    -- 抓取需要的实体
    local topick = {}
    for ent, v in pairs(cacheents) do
        local p = toprefab(ent.prefab)
        if needupdate[p] then
            if not topick[p] then
                topick[p] = {}
            end
            topick[p][ent] = 1
        end
    end
    for prefab, ents in pairs(topick) do
        local by_priority = needupdate[prefab]
        for _, priority in ipairs(ordered_priorities) do
            local by_chest = by_priority[priority]
            if by_chest then
                for chest, groups in pairs(by_chest) do
                    for _, group in ipairs(groups) do
                        TryPutToContainer(chest, ents, chest.sorachestdata.containers[group], range_filter)
                    end
                end
            end
        end
    end

end
local function UpdateChest(inst, data)
    for k, v in pairs(data.gem) do
        if updategem[k] then
            data.gemtask[k] = (data.gemtask[k] or 0) + (data.gem[k] * data.gem[k])
            if data.gemtask[k] >= updategem[k] then
                data.gemtick[k] = (data.gemtick[k] or 0) + 1
                data.gemtask[k] = 0
            end
        end
    end
    for k, v in pairs(data.gemtask) do
        if updategem[k] and (v % updategem[k]) == 0 then
            if GemTask[k] then
                GemTask[k](inst, data, data.gemtick[k] or 0)
            end
        end
    end
end

local function UpdateAllChest()
    if cmp.HasDayUpdate then
        cmp.HasDayUpdate = false
        return
    end
    local UnReg = {}
    for type, chests in pairs(allchest) do -- 统计失效箱子
        for k, v in pairs(chests) do
            if not (k:IsValid() and k.components.container) then
                if not UnReg[type] then
                    UnReg[type] = {}
                end
                UnReg[type][k] = 1
            end
        end
    end
    if next(UnReg) then
        for type, chests in pairs(UnReg) do -- 清理失效箱子
            for k, v in pairs(chests) do
                allchest[type][k] = nil
                updatechests[k] = nil
                orangechests[k] = nil
            end
        end
        cmp:ResetCache()
    end
    for k, v in pairs(updatechests) do -- 刷新有宝石的箱子
        UpdateChest(k, v) -- 只负责刷新宝石类  
    end
    OrangeTask()
    -- body
end
local function TryCacheEnt(inst, all) -- 尝试缓存下来

    if inst:IsInLimbo() then -- 不可见实体
        return true
    end
    if inst.components.health and inst.components.health:IsDead() then
        return
    end
    if inst:HasTag("decorationitem") then
        return
    end
    if inst:HasTag("activeprojectile") then
        return
    end
    if inst.components.inventoryitem and not inst.components.inventoryitem.owner then -- 无主的 缓存
        all[inst] = 1
    end
end
local AllEnts = SoraAPI.LeakTable()

local function UpdateAllEnts() -- 初步筛选一下不可能需要的实体
    AllEnts = SoraAPI.LeakTable()
    for k, v in pairs(SoraAPI.AllInv) do
        if not k.inlimbo then
            AllEnts[k] = 1
        end
    end
end
SoraAPI.UpdateAllEnts = UpdateAllEnts
local function NewEnt(inst, v)
    if v.prefab and v.replica.inventoryitem and not v:IsInLimbo() then
        AllEnts[v] = 1
    end
end
function UpdateEnts() -- 尝试缓存有用的实体 减少运算量
    if not TheWorld.components.sorachestmanager.UpdateEntsCD() then
        return
    end

    local UpdateAllEntsCD = TheWorld.components.sorachestmanager.UpdateAllEntsCD()
    if UpdateAllEntsCD then
        UpdateAllEnts()
    end
    cacheents = SoraAPI.LeakTableKV()
    for v, k in pairs(AllEnts) do
        TryCacheEnt(v, cacheents)
    end
end

local function ResetChestData(inst, doer)
    if not inst.sorachestdata then
        return
    end
    if not inst.components.container then
        return
    end
    local data = inst.sorachestdata
    local container = inst.components.container
    local pos = inst:GetPosition()
    data.gem = {}
    data.gemtask = data.gemtask or {}
    data.gemtick = data.gemtick or {}
    for k, v in pairs(data.controls) do -- 统计宝石
        local item = container:GetItemInSlot(v)
        if item and item:HasTag("gem") then
            data.gem[item.prefab] = (data.gem[item.prefab] or 0) + 1
            if item.components.stackable and item.components.stackable.stacksize > 1 then
                local itemdrop = item.components.stackable:Get(item.components.stackable.stacksize - 1)
                if itemdrop then
                    itemdrop.Transform:SetPosition(pos:Get())
                    if itemdrop.components.inventoryitem then
                        itemdrop.components.inventoryitem:OnDropped(true)
                    end
                    itemdrop.prevcontainer = nil
                    itemdrop.prevslot = nil
                    inst:PushEvent("dropitem", {
                        item = itemdrop
                    })
                end
            end
        elseif item then
            container:DropItemBySlot(v)
        end
    end
    if data.gem.orangegem and data.gem.orangegem > 0 then
        orangechests[inst] = data
    else
        orangechests[inst] = nil
    end
    if inst.components.preserver then
        local rate =
            (data.gem.redgem or 0) * (data.gem.redgem or 0) + (data.gem.bluegem or 0) * (data.gem.bluegem or 0) * -1 +
                0.5
        inst.components.preserver:SetPerishRateMultiplier(rate * 2)
    end
    for k, v in pairs(data.gemtask) do
        if not data.gem[k] then
            data.gemtask[k] = nil
        end
    end
    if data.gemtask and data.gemtask.yellowgem then
        data.gemtask.yellowgem = 30
    end
    if data.gemtask and data.gemtask.purplegem then
        data.gemtask.purplegem = 59
    end
    data.c = {}
    if InGamePlay then
        for k, slots in pairs(data.containers) do
            local first
            local drop_first
            for ik, slot in pairs(slots) do
                local item = container:GetItemInSlot(slot)
                if item then
                    local p = toprefab(item.prefab)
                    if notdrop[p] then
                        drop_first = drop_first or p
                    else
                        first = first or p
                    end
                    if first ~= p and not notdrop[p] then -- 丢弃多余的 
                        container:DropItemBySlot(slot)
                    end
                end
            end
            data.c[k] = first or drop_first -- 选定拾取的
            if not data.c[k] and inst.sorasign then
                data.c[k] = toprefab(inst.sorasign.name)
            end
        end
        TheWorld.components.sorachestmanager:ResetCache()
    end
    -- data.pick = 1
    local needupdate = false
    for k, v in pairs(data.gem) do
        if updategem[k] then
            needupdate = true
        end
    end
    if needupdate then
        updatechests[inst] = data -- 下一次刷新
    elseif updatechests[inst] then
        updatechests[inst] = nil
    end
end
local function OnOpen(inst, event)
    -- SoraAPI.CheckChestValid(inst)
end
local function OnClose(inst, event)
    local doer = event and event.doer
    ResetChestData(inst, doer)
    if not (doer and doer:HasTag("player")) then
        return
    end

    if not inst.sorachestdata then
        return
    end
    if not inst.components.container then
        return
    end
    if event and event.dontget then
        return
    end
    -- SoraAPI.CheckChestValid(inst)
    local data = inst.sorachestdata
    inst:DoTaskInTime(0,
        function() -- 因为直接往箱子里放东西的时候 会先释放物品 然后打开容器 放入   打开容器触发旧容器的onclose 这时候会尝试收取 
            GetItem(inst, data)
        end)

    if inGamePlay and data.gem.greengem and data.gem.greengem > 0 and doer and doer:HasTag("player") and
        not data.bangreen then
        inst:DoTaskInTime(0.1, function()
            if TUNING.SORA2CHESTGREEN then
                return
            end
            for k, container in pairs(data.containers) do
                HeLiMiZhi(inst, doer, data.gem.greengem * data.gem.greengem * 2, container)
            end
        end)
    end
end
FindPrefab()

local function HitProtect(inst, data)
    if not inst.components.workable then
        return
    end
    if not (inst.hitcount and inst.hitcd) then
        inst.hitcount = 0
        inst.hitcd = SoraCD(30)
    end
    if inst.hitcd() then
        inst.hitcount = 0
        inst.components.workable.workleft = 10
    else
        inst.hitcount = inst.hitcount + 1
        if inst.components.container and not inst.components.container:IsEmpty() then
            inst.hitcount = 1
        end
        if inst.hitcount > 4 then
            inst.components.workable.workleft = 0
        else
            inst.components.workable.workleft = 10
        end
    end
end
local function OnItemGet(inst, data)
    local controls = inst.sorachestdata.controls
    if data and data.item and data.slot then
        if table.contains(controls, data.slot) and data.item:HasTag("gem") then
            data.item:AddTag("nocrafting")
        end

    end
end
local function OnItemLose(inst, data)
    local controls = inst.sorachestdata.controls
    if data and data.prev_item and data.slot then
        if table.contains(controls, data.slot) and data.prev_item:HasTag("gem") then
            data.prev_item:RemoveTag("nocrafting")
        end
    end
end
local ChestData = SoraAPI.ChestData
local com = Class(function(self, inst)
    self.inst = inst
    cmp = self
    self.stoptime = 0
    -- item -> { time, groups = weak-key { [chest] = {container_group, ...} } }
    self.chestcache = {}
    self.UpdateEntsCD = SoraCD(1)
    self.UpdateAllEntsCD = SoraCD(10)
    self.UpdateAllChestTask = inst:DoPeriodicTask(1, UpdateAllChest)
    -- self.UpdateEntsTask = inst:DoPeriodicTask(1, UpdateEnts)
    inst:WatchWorldState("cycles", function()
        inst:DoTaskInTime(1, DayUpdate)
        inst:DoTaskInTime(3, DayUpdate)
        inst:DoTaskInTime(5, DayUpdate)
    end)
    inst:ListenForEvent("entity_spawned", NewEnt)
    self.DayUpdate = DayUpdate
    self.GetItem = GetItem
end)
function com:SetStopTime(time)
    self.stoptime = time + GetTime()
end
function com:Pause(yes)
    self.stoptime = yes and -1 or 0
end
function com:IsStop()
    if self.stoptime < 0 then
        return true
    elseif self.stoptime == 0 then
        return false
    else
        return self.stoptime > GetTime()
    end
end
function com:GetStopTime(doer)
    local tosay = ""
    if self.stoptime == 0 then
        tosay = "正常收集中"
    elseif self.stoptime < 0 then
        tosay = "暂停收集中"
    else
        tosay = tostring(math.floor(self.stoptime - GetTime())) .. "s后恢复收集"
    end
    if doer then
        SoraAPI.Say(doer, tosay)
    end
    return tosay
end

function com:GetBuilderChest(doer)
    local chests = {}
    for type, v in pairs(allchest) do
        for chest, v in pairs(allchest[type]) do
            if chest and chest:IsValid() and
                (TUNING.SORACHESTRANGE > 2000 or chest:GetDistanceSqToInst(doer) <
                    (TUNING.SORACHESTRANGE * TUNING.SORACHESTRANGE)) then
                table.insert(chests, chest)
            end
        end
    end
    return chests
end
function com:ResetCache(item)
    if item then
        self.chestcache[item] = nil
    else
        self.chestcache = {}
    end
end
function com:GetDebugCache()
    print(GetTableSize(cacheents), GetTableSize(updateents), GetTableSize(updatechests))
    return cacheents, updateents, updatechests
end
function com:GetCacheChest(item)
    local chestcache = self.chestcache
    local needprefab = toprefab(item)
    local t = GetTime()
    if chestcache[item] and (t - chestcache[item].time) < 10 then
        return chestcache[item].groups
    end

    local groups_by_chest = SoraAPI.LeakTable()
    chestcache[item] = {
        time = t,
        groups = groups_by_chest
    }
    for type, v in pairs(allchest) do
        for chest, data in pairs(allchest[type]) do
            if not data.selfcontainer then
                for k, v in pairs(data.c) do
                    if v == needprefab then
                        local groups = groups_by_chest[chest]
                        if not groups then
                            groups = {}
                            groups_by_chest[chest] = groups
                        end
                        table.insert(groups, k)
                    end
                end
            end
        end
    end
    return groups_by_chest
end

function com:GetItems(chest, k)
    local items = {}
    local toget = chest.sorachestdata.containers[k]
    if toget then
        for k, v in pairs(toget) do
            local item = chest.components.container:GetItemInSlot(v)
            if item then
                table.insert(items, item)
            end
        end
    end
    return items
end
local function CanUseChestForGlobalCrafting(chest)
    local container = chest:IsValid() and chest.components.container
    return container ~= nil
end
function com:HasItem(doer, item, need)
    local chests = self:GetCacheChest(item)
    local find = 0
    for chest, groups in pairs(chests) do
        if CanUseChestForGlobalCrafting(chest) and (TUNING.SORACHESTRANGE > 2000 or
            (chest:GetDistanceSqToInst(doer) < TUNING.SORACHESTRANGE * TUNING.SORACHESTRANGE)) then
            for _, group in ipairs(groups) do
                local items = self:GetItems(chest, group)
                local keepone = 1
                for _, it in pairs(items) do
                    if it.prefab == item and not it:HasTag("nocrafting") then
                        find = find + (it.components.stackable and it.components.stackable.stacksize or 1) - keepone
                        keepone = 0
                        if find >= need then
                            return find >= need, find
                        end
                    end
                end
            end
        end
    end
    return find >= need, find
end
function com:GetIngredients(doer, item, need)
    local chests = self:GetCacheChest(item)
    local find = 0
    local itemsfind = {}
    for chest, groups in pairs(chests) do
        if CanUseChestForGlobalCrafting(chest) and (TUNING.SORACHESTRANGE > 2000 or
            (chest:GetDistanceSqToInst(doer) < TUNING.SORACHESTRANGE * TUNING.SORACHESTRANGE)) then
            for _, group in ipairs(groups) do
                local items = self:GetItems(chest, group)
                local keepone = 1
                for _, it in pairs(items) do
                    if it.prefab == item and not it:HasTag("nocrafting") then
                        if it.components.stackable then
                            local get = need - find
                            get = math.min(it.components.stackable.stacksize - keepone, get)
                            itemsfind[it] = get
                            find = find + get
                        else
                            if keepone > 0 then
                            else
                                itemsfind[it] = 1
                                find = find + 1
                            end
                        end
                        keepone = 0
                        if find >= need then
                            return itemsfind
                        end
                    end
                end
            end
        end
    end
    return itemsfind
end

function com:RegType(type, data)
    data.controls = data.controls or {}
    data.containers = data.containers or {}
    data.c = {}
    data.gem = {}

    data.update = {}
    data.updated = {}
    ChestData[type] = data
    orderData = {}
    for k, v in pairs(ChestData) do
        table.insert(orderData, {k, v.pri or 0})
    end
    table.sort(orderData, function(a, b)
        return a[2] > b[2]
    end)
end
function com:TryFixSlotData(con, data, item, slot)
    local p = toprefab(item.prefab)
    for k, v in pairs(data.containers) do
        for _, slotnew in pairs(data.containers[k]) do
            if slotnew == slot then
                -- 找到归宿格子了 
                if data.c[k] == p then
                    -- 一致 不需要更新
                    return
                end
                -- 不一致 看看是不是空的 是空的就更新
                local IsEmpty = true
                for __, slottest in pairs(data.containers[k]) do
                    local it = con:GetItemInSlot(slottest)
                    if it and toprefab(it.prefab) ~= p then
                        IsEmpty = false
                    end
                end
                if IsEmpty then
                    data.c[k] = p
                end
                return
            end
        end
    end
end
function com:FindBestSlot(con, data, item)
    local p = toprefab(item.prefab)
    local find = nil
    local findnil = nil
    for k, v in pairs(data.containers) do
        if not findnil and not data.c[k] then
            findnil = k
        end
        if data.c[k] == p then
            for _, slotnew in pairs(data.containers[k]) do
                local it = con:GetItemInSlot(slotnew)
                if it then
                    if CanStack(it, item) then
                        return slotnew
                    end
                end
            end
            for _, slotnew in pairs(data.containers[k]) do
                local it = con:GetItemInSlot(slotnew)
                if not it then
                    return slotnew
                end
            end
        end
    end
    if findnil then
        for _, slotnew in pairs(data.containers[findnil]) do
            local it = con:GetItemInSlot(slotnew)
            if not it then
                data.c[findnil] = p
                return slotnew
            end
        end
    end
end
local function CreateChestInstanceData(template)
    local data = {}
    for k, v in pairs(template) do
        if k == "controls" or k == "containers" then
            -- These are read-only container definitions and can be shared by type.
            data[k] = v
        elseif type(v) == "table" then
            data[k] = deepcopy(v)
        else
            data[k] = v
        end
    end
    data.c = {}
    data.gem = {}
    data.gemtask = {}
    data.gemtick = {}
    data.update = {}
    data.updated = {}
    return data
end
function com:RegByType(chest, type)
    if not chest.components.container then
        return
    end
    if ChestData[type] then
        if not allchest[type] then
            allchest[type] = SoraAPI.LeakTable()
        end
        allchest[type][chest] = CreateChestInstanceData(ChestData[type])
        chest.sorachestdata = allchest[type][chest]
        chest.sorachesttype = type
        chest:DoTaskInTime(0, ResetChestData)
        chest:ListenForEvent("onopen", OnOpen)
        chest:ListenForEvent("onclose", OnClose)
        chest:ListenForEvent("onremove", OnChestRemove)
        chest:ListenForEvent("worked", HitProtect)
        chest:ListenForEvent("itemget", OnItemGet)
        chest:ListenForEvent("itemlose", OnItemLose)
        chest:AddTag("sorasmartchest")
        if not chest.components.container.SoraOldGiveItem then
            chest.components.container.SoraOldGiveItem = chest.components.container.GiveItem
            chest.components.container.GiveItem = function(s, item, slot, src_pos, drop_on_fail)
                --print(s, item, slot, src_pos, drop_on_fail)
                if not s.soragiving and slot and item then
                    self:TryFixSlotData(s, chest.sorachestdata, item, slot)
                elseif not s.soragiving and not slot and item then
                    local newslot = self:FindBestSlot(s, chest.sorachestdata, item)
                    if newslot then
                        slot = newslot
                    end
                end
                return chest.components.container.SoraOldGiveItem(s, item, slot, src_pos, drop_on_fail)
            end
        end
        local oldfn = chest.components.container.OnRemoveFromEntity
        chest.components.container.OnRemoveFromEntity = function(...)
            self:UnReg(chest)
        end
    end
end
function com:UnReg(chest)
    if chest.sorachesttype and allchest[chest.sorachesttype] then
        if chest.components.container.SoraOldGiveItem then
            chest.components.container.GiveItem = chest.components.container.SoraOldGiveItem
            chest.components.container.SoraOldGiveItem = nil
        end
        chest:RemoveEventCallback("onopen", OnOpen)
        chest:RemoveEventCallback("onclose", OnClose)
        chest:RemoveEventCallback("worked", HitProtect)
        chest:RemoveEventCallback("itemget", OnItemGet)
        chest:RemoveEventCallback("itemlose", OnItemLose)
        updatechests[chest] = nil
        orangechests[chest] = nil
        chest.sorachestdata = nil
        allchest[chest.sorachesttype][chest] = nil
        chest:RemoveTag("sorasmartchest")
        self:ResetCache(nil)
    end
end

function com:UpdateChest(chest)
    UpdateChest(chest)
end
function com:OnClose(chest, doer, dontget)
    OnClose(chest, {
        doer = doer,
        dontget = dontget or false
    })
end

function com:UpdateAllChest()
    UpdateAllChest()
end

function com:GetDebugString()
    local str = {"\nSoraChest"}
    table.insert(str, "collect:" .. self:GetStopTime())
    table.insert(str, "-----allchest-------")
    local trace = true
    for k, v in pairs(allchest) do
        table.insert(str, "prefab:" .. tostring(k) .. " num:" .. GetTableSize(v))
        if trace then
            for ik, iv in pairs(v) do
                if trace then
                    table.insert(str, "------------------------")
                    for key, va in pairs(iv) do
                        local ret, json = pcall(json.encode, va)
                        table.insert(str, "key:" .. key .. "  v:" .. tostring(json))
                    end
                    table.insert(str, "------------------------")
                    trace = false
                end
            end
        end
    end
    table.insert(str, "-----update-" .. GetTableSize(updatechests) .. "------")

    table.insert(str, "-----Ents-" .. GetTableSize(Ents) .. "|" .. GetTableSize(cacheents) .. "------")
    return table.concat(str, "\n")
end

return com
