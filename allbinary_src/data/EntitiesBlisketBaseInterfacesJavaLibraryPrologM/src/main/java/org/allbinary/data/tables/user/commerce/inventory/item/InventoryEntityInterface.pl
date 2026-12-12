% Generated Code Do Not Modify

jclass('JcInventoryEntityInterface', 'JObject', ['JcBasicDataTableInterface'], [], [], 'org.allbinary.data.tables.user.commerce.inventory.item', interface).

jmethod('JcInventoryEntityInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcInventoryEntityInterface', i, jm_getItem, [l_id],
    [abstract('JcInventoryEntityInterface.getItem')]).

    
jmethod('JcInventoryEntityInterface', i, jm_getItems, [l_storeFrontInterface],
    [abstract('JcInventoryEntityInterface.getItems')]).

    
jmethod('JcInventoryEntityInterface', i, jm_getWeight, [l_id],
    [abstract('JcInventoryEntityInterface.getWeight')]).

    
jmethod('JcInventoryEntityInterface', i, jm_deleteWhere, [l_key, l_value],
    [abstract('JcInventoryEntityInterface.deleteWhere')]).

    
jmethod('JcInventoryEntityInterface', i, jm_insert, [l_values],
    [abstract('JcInventoryEntityInterface.insert')]).

    
jmethod('JcInventoryEntityInterface', i, jm_update, [l_updatedValues],
    [abstract('JcInventoryEntityInterface.update')]).

