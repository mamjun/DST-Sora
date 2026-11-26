local SavePosition = {}

-- 只沿已知的物品存储字段递归。传送器副端 item2 使用原位置解包。
function SavePosition.Strip(record)
    if type(record) ~= "table" or type(record.prefab) ~= "string" then
        return record
    end
    record.x = nil
    record.y = nil
    record.z = nil

    local data = record.data
    if type(data) ~= "table" then
        return record
    end
    local container = data.container
    if type(container) == "table" and type(container.items) == "table" then
        for _, item in pairs(container.items) do
            SavePosition.Strip(item)
        end
    end
    local list = data.soralistcontainer
    if type(list) == "table" and type(list.slots) == "table" then
        for _, records in pairs(list.slots) do
            if type(records) == "table" then
                for _, entry in pairs(records) do
                    if type(entry) == "table" then
                        SavePosition.Strip(entry.data)
                    end
                end
            end
        end
    end
    local packer = data.sorapacker
    if type(packer) == "table" and type(packer.item) == "table" then
        SavePosition.Strip(packer.item.item)
    end
    return record
end

return SavePosition
