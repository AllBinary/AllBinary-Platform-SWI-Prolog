% Generated Code Do Not Modify

jclass('JcInventoryColumnUtil', 'JObject', [], [f_logUtil = null, f_basicItemData = null], ['instance' = null], 'views.generic.inventory', class).

jmethod('JcInventoryColumnUtil', s, jclinit, [],
    [nop,
        set(sf('JcInventoryColumnUtil', 'instance'), new('JcInventoryColumnUtil', []))]).

jmethod('JcInventoryColumnUtil', s, jnew, [],
    [ret(alloc('JcInventoryColumnUtil', jinit_JcInventoryColumnUtil, [], false))]).

jmethod('JcInventoryColumnUtil', i, jinit_JcInventoryColumnUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, []))]).

    
jmethod('JcInventoryColumnUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInventoryColumnUtil', 'instance'))]).

    
jmethod('JcInventoryColumnUtil', i, jm_getColumnWhereLike, [l_inventoryEntity, l_category, l_column],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Start Category: "), str(l_category)), this, "getKeywords"])),
        local(l_keywords, new('JcBasicArrayListD', [])),
        local(l_vectorOfHashMaps, send(l_inventoryEntity, jm_getAllRows, [])),
        local(l_size, send(l_vectorOfHashMaps, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_hashMap, send(l_vectorOfHashMaps, jm_get, [l_index])),
            local(l_categoryName, send(l_hashMap, jm_get, [fld(fld(this, f_basicItemData), f_CATEGORY)])),
            if(and(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_categoryName])), send(l_categoryName, jm_startsWith, [l_category])), [
                do(send(l_keywords, jm_add, [send(l_hashMap, jm_get, [l_column])]))], [])]),
        ret(l_keywords)]).

