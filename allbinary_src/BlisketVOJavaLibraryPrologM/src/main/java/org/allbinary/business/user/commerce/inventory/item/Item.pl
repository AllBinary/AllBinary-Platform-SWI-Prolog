% Generated Code Do Not Modify

jclass('JcItem', 'JcBasicItem', ['JcOrderItemInterface'], [f_group = null, f_tax = null, f_shippingType = null, f_shippingCost = null, f_shippedDate = null, f_shippingAddress = null, f_special = null], [], 'org.allbinary.business.user.commerce.inventory.item', class).

jmethod('JcItem', s, jclinit, [],
    [nop,
        do(scall('JcBasicItem', jclinit, []))]).

    
jmethod('JcItem', s, jnew, [l_itemHashMap],
    [ret(alloc('JcItem', jinit_JcItem, [l_itemHashMap], false))]).

jmethod('JcItem', i, jinit_JcItem, [l_itemHashMap],
    [nop,
        do(nv(this, 'JcBasicItem', jinit_JcBasicItem, [l_itemHashMap])),
        do(send(this, jm_setData, [l_itemHashMap]))]).

    
jmethod('JcItem', s, jnew, [],
    [ret(alloc('JcItem', jinit_JcItem, [], false))]).

jmethod('JcItem', i, jinit_JcItem, [],
    [nop,
        do(nv(this, 'JcBasicItem', jinit_JcBasicItem, [])),
        local(l_EMPTY, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_group), l_EMPTY),
        set(fld(this, f_tax), l_EMPTY),
        set(fld(this, f_shippingType), l_EMPTY),
        set(fld(this, f_shippingCost), l_EMPTY),
        set(fld(this, f_shippingAddress), new('JcStreetAddress', []))]).

    
jmethod('JcItem', i, jm_setData, [l_itemHashMap],
    [nop,
        set(fld(this, f_group), send(l_itemHashMap, jm_get, [sf('JcShippingMethodData', 'GROUP')])),
        set(fld(this, f_tax), send(l_itemHashMap, jm_get, [sf('JcOrderHistoryData', 'TAX')])),
        set(fld(this, f_shippingType), send(l_itemHashMap, jm_get, [sf('JcShippingMethodData', 'NAME')])),
        set(fld(this, f_shippingCost), send(l_itemHashMap, jm_get, [sf('JcShippingMethodData', 'COST')])),
        set(fld(this, f_shippedDate), send(l_itemHashMap, jm_get, [sf('JcOrderHistoryData', 'SHIPPEDDATE')])),
        do(send(l_itemHashMap, jm_put, [sf('JcStreetAddressData', 'NAME'), send(l_itemHashMap, jm_get, [sf('JcShippingAddressData', 'NAME')])])),
        do(send(l_itemHashMap, jm_put, [sf('JcStreetAddressData', 'STREET'), send(l_itemHashMap, jm_get, [sf('JcShippingAddressData', 'STREET')])])),
        do(send(l_itemHashMap, jm_put, [sf('JcStreetAddressData', 'CITY'), send(l_itemHashMap, jm_get, [sf('JcShippingAddressData', 'CITY')])])),
        do(send(l_itemHashMap, jm_put, [sf('JcStreetAddressData', 'STATE'), send(l_itemHashMap, jm_get, [sf('JcShippingAddressData', 'STATE')])])),
        do(send(l_itemHashMap, jm_put, [sf('JcStreetAddressData', 'CODE'), send(l_itemHashMap, jm_get, [sf('JcShippingAddressData', 'CODE')])])),
        do(send(l_itemHashMap, jm_put, [sf('JcStreetAddressData', 'COUNTRY'), send(l_itemHashMap, jm_get, [sf('JcShippingAddressData', 'COUNTRY')])])),
        set(fld(this, f_shippingAddress), new('JcStreetAddress', [l_itemHashMap]))]).

    
jmethod('JcItem', i, jm_setGroup, [l_value],
    [nop,
        set(fld(this, f_group), l_value)]).

    
jmethod('JcItem', i, jm_setTax, [l_value],
    [nop,
        set(fld(this, f_tax), l_value)]).

    
jmethod('JcItem', i, jm_setShippingType, [l_value],
    [nop,
        set(fld(this, f_shippingType), l_value)]).

    
jmethod('JcItem', i, jm_setShippingCost, [l_value],
    [nop,
        set(fld(this, f_shippingCost), l_value)]).

    
jmethod('JcItem', i, jm_setShippingAddress, [l_value],
    [nop,
        set(fld(this, f_shippingAddress), l_value)]).

    
jmethod('JcItem', i, jm_setSpecial, [l_value],
    [nop,
        set(fld(this, f_special), l_value)]).

    
jmethod('JcItem', i, jm_getGroup, [],
    [nop,
        ret(fld(this, f_group))]).

    
jmethod('JcItem', i, jm_getTax, [],
    [nop,
        ret(fld(this, f_tax))]).

    
jmethod('JcItem', i, jm_getShippingType, [],
    [nop,
        ret(fld(this, f_shippingType))]).

    
jmethod('JcItem', i, jm_getShippingCost, [],
    [nop,
        ret(fld(this, f_shippingCost))]).

    
jmethod('JcItem', i, jm_getShippingAddress, [],
    [nop,
        ret(fld(this, f_shippingAddress))]).

    
jmethod('JcItem', i, jm_getSpecial, [],
    [nop,
        ret(fld(this, f_special))]).

    
jmethod('JcItem', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, sup(this, 'JcBasicItem', jm_toHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcShippingMethodData', 'GROUP'), fld(this, f_group)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'TAX'), fld(this, f_tax)])),
        do(send(l_hashMap, jm_put, [sf('JcShippingMethodData', 'NAME'), fld(this, f_shippingType)])),
        do(send(l_hashMap, jm_put, [sf('JcShippingMethodData', 'COST'), fld(this, f_shippingCost)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'SHIPPEDDATE'), fld(this, f_shippedDate)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_SPECIAL), fld(this, f_special)])),
        ret(l_hashMap)]).

