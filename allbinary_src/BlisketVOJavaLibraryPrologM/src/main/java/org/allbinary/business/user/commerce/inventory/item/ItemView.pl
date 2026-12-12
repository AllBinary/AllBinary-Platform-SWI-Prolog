% Generated Code Do Not Modify

jclass('JcItemView', 'JObject', [], [f_itemInterface = null, f_vector = null], [], 'org.allbinary.business.user.commerce.inventory.item', class).

jmethod('JcItemView', s, jclinit, [],
    [nop]).

    
jmethod('JcItemView', s, jnew, [l_itemInterface, l_vector],
    [ret(alloc('JcItemView', jinit_JcItemView, [l_itemInterface, l_vector], false))]).

jmethod('JcItemView', i, jinit_JcItemView, [l_itemInterface, l_vector],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_itemInterface), l_itemInterface),
        set(fld(this, f_vector), l_vector)]).

    
jmethod('JcItemView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(fld(this, f_itemInterface), jm_toHashMap, [])),
        local(l_keySet, send(l_hashMap, jm_keySet, [])),
        local(l_node, send(l_document, jm_createElement, [sf('JcItemData', 'ITEM')])),
        local(l_basicItemView, new('JcBasicItemView', [fld(this, f_itemInterface), fld(this, f_vector)])),
        do(send(l_node, jm_appendChild, [send(l_basicItemView, jm_toXmlNode, [l_document])])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_nameArray, send(l_keySet, jm_toArray, [])),
        local(l_size, alen(l_nameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_name, idx(l_nameArray, l_index)),
            local(l_value, send(l_hashMap, jm_get, [l_name])),
            set(l_value, send(l_stringUtil, jm_getNonNull, [l_value])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_value])]))]),
        local(l_shippingAddressNode, send(l_document, jm_createElement, [sf('JcStreetAddressData', 'NAME')])),
        do(send(l_shippingAddressNode, jm_appendChild, [send(send(fld(this, f_itemInterface), jm_getShippingAddress, []), jm_toXmlNode, [l_document])])),
        ret(l_node)]).

