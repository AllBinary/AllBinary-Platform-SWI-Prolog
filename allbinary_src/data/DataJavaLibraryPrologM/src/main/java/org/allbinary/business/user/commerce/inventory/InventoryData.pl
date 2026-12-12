% Generated Code Do Not Modify

jclass('JcInventoryData', 'JObject', [], [], ['INVENTORY' = null], 'org.allbinary.business.user.commerce.inventory', class).

jmethod('JcInventoryData', s, jclinit, [],
    [nop,
        set(sf('JcInventoryData', 'INVENTORY'), "INVENTORY")]).

jmethod('JcInventoryData', s, jnew, [],
    [ret(alloc('JcInventoryData', jinit_JcInventoryData, [], false))]).

jmethod('JcInventoryData', i, jinit_JcInventoryData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

