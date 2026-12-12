% Generated Code Do Not Modify

jclass('JcBasket', 'JObject', ['JcBasketInterface', 'JcSerializable'], [f_items = null], [], 'org.allbinary.business.user.commerce.inventory.basket', class).

jmethod('JcBasket', s, jclinit, [],
    [nop]).

    
jmethod('JcBasket', s, jnew, [],
    [ret(alloc('JcBasket', jinit_JcBasket, [], false))]).

jmethod('JcBasket', i, jinit_JcBasket, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_items), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, []))]).

    
jmethod('JcBasket', i, jm_addItem, [l_id, l_num],
    [nop,
        if(send(fld(this, f_items), jm_containsKey, [l_id]), [
            local(l_oldNumStr, rt(newString, [send(fld(this, f_items), jm_get, [l_id])])),
            local(l_oldNumInt, scall('JcInteger', jm_valueOf, [l_oldNumStr])),
            local(l_numInt, scall('JcInteger', jm_valueOf, [l_num])),
            local(l_newNumInt, bin(i, add, send(l_oldNumInt, jm_intValue, []), send(l_numInt, jm_intValue, []))),
            do(send(fld(this, f_items), jm_put, [l_id, send(l_newNumInt, jm_toString, [])]))], [
            do(send(fld(this, f_items), jm_put, [l_id, l_num]))])]).

    
jmethod('JcBasket', i, jm_removeItem, [l_id],
    [nop,
        do(send(fld(this, f_items), jm_remove, [l_id]))]).

    
jmethod('JcBasket', i, jm_adjustItem, [l_id, l_num],
    [nop,
        if(cmp(gt, send(scall('JcInteger', jm_valueOf, [l_num]), jm_intValue, []), 0), [
            do(send(fld(this, f_items), jm_put, [l_id, l_num]))], [
            do(send(fld(this, f_items), jm_remove, [l_id]))])]).

    
jmethod('JcBasket', i, jm_getTotalWeight, [],
    [nop,
        local(l_itemsAndNumberInBasket, send(this, jm_getItems, [])),
        local(l_totalWeight, new('JcMoney', [])),
        if(cmp(gt, send(l_itemsAndNumberInBasket, jm_size, []), 0), [
            local(l_items, send(l_itemsAndNumberInBasket, jm_keySet, [])),
            local(l_product, null),
            local(l_weightFloat, null),
            local(l_itemArray, send(l_items, jm_toArray, [])),
            local(l_size, alen(l_itemArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_product, rt(newString, [idx(l_itemArray, l_index)])),
                set(l_weightFloat, send(new('JcInventoryEntity', []), jm_getWeight, [l_product])),
                set(l_weightFloat, bin(d, mul, send(send(this, jm_getNumberOf, [l_product]), jm_floatValue, []), send(l_weightFloat, jm_floatValue, []))),
                do(send(l_totalWeight, jm_add, [send(l_weightFloat, jm_toString, [])]))])], []),
        ret(send(l_totalWeight, jm_toString, []))]).

    
jmethod('JcBasket', i, jm_getNumberOfItems, [],
    [nop,
        ret(send(fld(this, f_items), jm_size, []))]).

    
jmethod('JcBasket', i, jm_getIds, [],
    [nop,
        local(l_set, send(fld(this, f_items), jm_keySet, [])),
        ret(l_set)]).

    
jmethod('JcBasket', i, jm_getItems, [],
    [nop,
        ret(fld(this, f_items))]).

    
jmethod('JcBasket', i, jm_getNumberOf, [l_product],
    [nop,
        local(l_numStr, send(fld(this, f_items), jm_get, [l_product])),
        ret(scall('JcInteger', jm_valueOf, [l_numStr]))]).

    
jmethod('JcBasket', i, jm_getSubTotal, [],
    [nop,
        local(l_itemsAndNumberInBasket, send(this, jm_getItems, [])),
        local(l_subTotal, new('JcMoney', [])),
        if(cmp(gt, send(l_itemsAndNumberInBasket, jm_size, []), 0), [
            local(l_items, send(l_itemsAndNumberInBasket, jm_keySet, [])),
            local(l_inventoryEntityFactory, scall('JcInventoryEntityFactory', jm_getInstance, [])),
            local(l_inventoryEntity, send(l_inventoryEntityFactory, jm_getInventoryEntityInstance, [])),
            local(l_itemArray, send(l_items, jm_toArray, [])),
            local(l_size, alen(l_itemArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_product, rt(newString, [idx(l_itemArray, l_index)])),
                local(l_itemInterface, send(l_inventoryEntity, jm_getItem, [l_product])),
                local(l_productTotal, send(l_itemInterface, jm_getPrice, [])),
                do(send(l_productTotal, jm_multiply, [send(send(this, jm_getNumberOf, [l_product]), jm_intValue, [])])),
                do(send(l_subTotal, jm_add, [send(l_productTotal, jm_toString, [])]))])], []),
        ret(l_subTotal)]).

