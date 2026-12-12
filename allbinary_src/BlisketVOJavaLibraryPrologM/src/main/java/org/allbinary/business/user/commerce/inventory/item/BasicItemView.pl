% Generated Code Do Not Modify

jclass('JcBasicItemView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_commonStrings = null, f_basicItemData = null, f_itemInterface = null, f_vector = null], [], 'org.allbinary.business.user.commerce.inventory.item', class).

jmethod('JcBasicItemView', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicItemView', s, jnew, [l_itemInterface, l_vector],
    [ret(alloc('JcBasicItemView', jinit_JcBasicItemView, [l_itemInterface, l_vector], false))]).

jmethod('JcBasicItemView', i, jinit_JcBasicItemView, [l_itemInterface, l_vector],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_itemInterface), l_itemInterface),
        set(fld(this, f_vector), l_vector)]).

    
jmethod('JcBasicItemView', i, jm_toXmlNode, [l_document],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "toXmlNode"]))], []),
        local(l_hashMap, send(fld(this, f_itemInterface), jm_toHashMap, [])),
        local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_IMAGE), l_EMPTY_STRING])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_keySet, send(l_hashMap, jm_keySet, [])),
        local(l_node, send(l_document, jm_createElement, [fld(fld(this, f_basicItemData), f_ITEM)])),
        local(l_nameArray, send(l_keySet, jm_toArray, [])),
        local(l_size2, alen(l_nameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            local(l_name, idx(l_nameArray, l_index)),
            local(l_value, send(l_hashMap, jm_get, [l_name])),
            set(l_value, send(l_stringUtil, jm_getNonNull, [l_value])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_value])]))]),
        local(l_totalNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(fld(this, f_basicItemData), f_TOTAL), send(send(fld(this, f_itemInterface), jm_getTotal, []), jm_toString, [])])),
        do(send(l_node, jm_appendChild, [l_totalNode])),
        local(l_size, send(fld(this, f_vector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_domNodeInterface, send(fld(this, f_vector), jm_get, [l_index])),
            local(l_customNode, send(l_domNodeInterface, jm_toXmlNode, [l_document])),
            do(send(l_node, jm_appendChild, [l_customNode]))]),
        ret(l_node)]).

    
jmethod('JcBasicItemView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcBasicItemView', i, jm_view, [],
    [nop,
        ret(null)]).

