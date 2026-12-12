% Generated Code Do Not Modify

jclass('JcStoreFrontInventoryStatistics', 'JObject', ['JcStoreFrontInventoryStatisticsInterface'], [f_totalNumberOfItems = 0, f_totalInventorySaleValueMoney = null], [], 'org.allbinary.business.context.modules.storefront.statistics.inventory', class).

jmethod('JcStoreFrontInventoryStatistics', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontInventoryStatistics', s, jnew, [l_storeFrontInterface],
    [ret(alloc('JcStoreFrontInventoryStatistics', jinit_JcStoreFrontInventoryStatistics, [l_storeFrontInterface], false))]).

jmethod('JcStoreFrontInventoryStatistics', i, jinit_JcStoreFrontInventoryStatistics, [l_storeFrontInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_totalInventorySaleValueMoney), new('JcMoney', [])),
        local(l_inventoryEntityInterface, send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, [])),
        local(l_itemVector, send(l_inventoryEntityInterface, jm_getItems, [l_storeFrontInterface])),
        local(l_size, send(l_itemVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_itemInterface, send(l_itemVector, jm_get, [l_index])),
            local(l_numberInStock, send(send(l_itemInterface, jm_getNumber, []), jm_intValue, [])),
            set(fld(this, f_totalNumberOfItems), bin(l, add, fld(this, f_totalNumberOfItems), conv(l, l_numberInStock))),
            local(l_itemPriceMoney, send(l_itemInterface, jm_getPrice, [])),
            do(send(l_itemPriceMoney, jm_multiply, [l_numberInStock])),
            do(send(fld(this, f_totalInventorySaleValueMoney), jm_add, [send(l_itemPriceMoney, jm_toString, [])]))])]).

    
jmethod('JcStoreFrontInventoryStatistics', i, jm_getNumber, [],
    [nop,
        ret(fld(this, f_totalNumberOfItems))]).

    
jmethod('JcStoreFrontInventoryStatistics', i, jm_getTotal, [],
    [nop,
        ret(fld(this, f_totalInventorySaleValueMoney))]).

    
jmethod('JcStoreFrontInventoryStatistics', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(scall('JcStoreFrontInventoryStatisticsData', jm_getInstance, []), f_NUMBEROFITEMS), send(send(this, jm_getNumber, []), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [fld(scall('JcStoreFrontInventoryStatisticsData', jm_getInstance, []), f_TOTALVALUE), send(send(this, jm_getTotal, []), jm_toString, [])])),
        ret(l_hashMap)]).

    
jmethod('JcStoreFrontInventoryStatistics', i, jm_toVector, [],
    [nop,
        ret(null)]).

    
jmethod('JcStoreFrontInventoryStatistics', i, jm_getKey, [],
    [nop,
        ret(null)]).

