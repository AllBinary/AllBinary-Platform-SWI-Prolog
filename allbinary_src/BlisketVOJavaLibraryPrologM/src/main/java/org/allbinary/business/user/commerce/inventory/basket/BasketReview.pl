% Generated Code Do Not Modify

jclass('JcBasketReview', 'JObject', [], [f_items = null], [], 'org.allbinary.business.user.commerce.inventory.basket', class).

jmethod('JcBasketReview', s, jclinit, [],
    [nop]).

    
jmethod('JcBasketReview', s, jnew, [],
    [ret(alloc('JcBasketReview', jinit_JcBasketReview, [], false))]).

jmethod('JcBasketReview', i, jinit_JcBasketReview, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_items), new('JcBasicArrayListD', []))]).

    
jmethod('JcBasketReview', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcBasketReview', i, jm_addItem, [l_item],
    [nop,
        do(send(fld(this, f_items), jm_add, [l_item]))]).

    
jmethod('JcBasketReview', i, jm_getItems, [],
    [nop,
        ret(fld(this, f_items))]).

    
jmethod('JcBasketReview', i, jm_removeItem, [l_id],
    [nop,
        local(l_itemArray, send(fld(this, f_items), jm_toArray, [])),
        local(l_size, alen(l_itemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, idx(l_itemArray, l_index)),
            if(eq(send(send(l_item, jm_getId, []), jm_compareTo, [l_id]), 0), [
                do(send(fld(this, f_items), jm_remove, [l_item]))], [])])]).

    
jmethod('JcBasketReview', i, jm_adjustItem, [l_id, l_num],
    [nop,
        local(l_itemArray, send(fld(this, f_items), jm_toArray, [])),
        local(l_size, alen(l_itemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, idx(l_itemArray, l_index)),
            if(eq(send(send(l_item, jm_getId, []), jm_compareTo, [l_id]), 0), [
                do(send(l_item, jm_setNumber, [l_num]))], [])])]).

    
jmethod('JcBasketReview', i, jm_getTotalWeight, [],
    [nop,
        local(l_weightFloat, 0.0),
        local(l_itemArray, send(fld(this, f_items), jm_toArray, [])),
        local(l_size, alen(l_itemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, idx(l_itemArray, l_index)),
            set(l_weightFloat, bin(d, add, l_weightFloat, send(send(l_item, jm_getWeight, []), jm_floatValue, [])))]),
        ret(send(l_weightFloat, jm_toString, []))]).

    
jmethod('JcBasketReview', i, jm_getNumberOfItems, [],
    [nop,
        ret(send(fld(this, f_items), jm_size, []))]).

    
jmethod('JcBasketReview', i, jm_getIds, [],
    [nop,
        local(l_idSet, new('JcHashSet', [])),
        local(l_itemArray, send(fld(this, f_items), jm_toArray, [])),
        local(l_size, alen(l_itemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, idx(l_itemArray, l_index)),
            do(send(l_idSet, jm_add, [send(l_item, jm_getId, [])]))]),
        ret(l_idSet)]).

    
jmethod('JcBasketReview', i, jm_getNumberOf, [l_id],
    [nop,
        local(l_itemArray, send(fld(this, f_items), jm_toArray, [])),
        local(l_size, alen(l_itemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, idx(l_itemArray, l_index)),
            if(eq(send(send(l_item, jm_getId, []), jm_compareTo, [l_id]), 0), [
                ret(send(l_item, jm_getNumber, []))], [])]),
        ret(0)]).

    
jmethod('JcBasketReview', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcBasketData', 'BASKET')])),
        local(l_itemArray, send(fld(this, f_items), jm_toArray, [])),
        local(l_size, alen(l_itemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, idx(l_itemArray, l_index)),
            do(send(l_node, jm_appendChild, [send(new('JcItemView', [l_item, new('JcBasicArrayListD', [])]), jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

