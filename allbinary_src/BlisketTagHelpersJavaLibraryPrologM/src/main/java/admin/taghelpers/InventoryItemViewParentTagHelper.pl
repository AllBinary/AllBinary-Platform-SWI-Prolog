% Generated Code Do Not Modify

jclass('JcInventoryItemViewParentTagHelper', 'JObject', [], [], ['instance' = null], 'admin.taghelpers', class).

jmethod('JcInventoryItemViewParentTagHelper', s, jclinit, [],
    [nop,
        set(sf('JcInventoryItemViewParentTagHelper', 'instance'), new('JcInventoryItemViewParentTagHelper', []))]).

jmethod('JcInventoryItemViewParentTagHelper', s, jnew, [],
    [ret(alloc('JcInventoryItemViewParentTagHelper', jinit_JcInventoryItemViewParentTagHelper, [], false))]).

jmethod('JcInventoryItemViewParentTagHelper', i, jinit_JcInventoryItemViewParentTagHelper, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInventoryItemViewParentTagHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInventoryItemViewParentTagHelper', 'instance'))]).

    
jmethod('JcInventoryItemViewParentTagHelper', i, jm_getInventoryItemView, [l_inventoryTag],
    [nop,
        if(ne(l_inventoryTag, null), [
            do(send(this, jm_checkForValidationViewHelper, [send(l_inventoryTag, jm_getHelper, [])])),
            local(l_validationViewHelper, send(l_inventoryTag, jm_getHelper, [])),
            local(l_viewObject, send(l_validationViewHelper, jm_getViewObject, [])),
            if(ne(send(l_viewObject, jm_getTypeId, []), sf('JcInventoryItemView', 'TYPE_ID')), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Must have "])),
                do(send(l_stringBuffer, jm_append, ["InventoryItemView and not: "])),
                do(send(l_stringBuffer, jm_append, [send(send(send(l_inventoryTag, jm_getHelper, []), jm_getClass, []), jm_getName, [])])),
                throw(new('JcException', [send(l_stringBuffer, jm_toString, [])]))], []),
            ret(l_viewObject)], [
            throw(new('JcException', ["Must have parent tag."]))])]).

    
jmethod('JcInventoryItemViewParentTagHelper', i, jm_getDownloadableInventoryItemView, [l_inventoryTag],
    [nop,
        if(ne(l_inventoryTag, null), [
            do(send(this, jm_checkForValidationViewHelper, [send(l_inventoryTag, jm_getHelper, [])])),
            local(l_validationViewHelper, send(l_inventoryTag, jm_getHelper, [])),
            local(l_viewObject, send(l_validationViewHelper, jm_getViewObject, [])),
            if(ne(send(l_viewObject, jm_getTypeId, []), sf('JcDownloadableInventoryItemView', 'TYPE_ID')), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Must have "])),
                do(send(l_stringBuffer, jm_append, ["DownloadableInventoryItemView and not: "])),
                do(send(l_stringBuffer, jm_append, [send(send(send(l_inventoryTag, jm_getHelper, []), jm_getClass, []), jm_getName, [])])),
                throw(new('JcException', [send(l_stringBuffer, jm_toString, [])]))], []),
            ret(l_viewObject)], [
            throw(new('JcException', ["Must have parent tag."]))])]).

    
jmethod('JcInventoryItemViewParentTagHelper', i, jm_getRequestMapInterface, [l_inventoryTag],
    [nop,
        if(ne(l_inventoryTag, null), [
            do(send(this, jm_checkForValidationViewHelper, [send(l_inventoryTag, jm_getHelper, [])])),
            local(l_validationViewHelper, send(l_inventoryTag, jm_getHelper, [])),
            local(l_viewObject, send(l_validationViewHelper, jm_getViewObject, [])),
            if(and(ne(send(l_viewObject, jm_getTypeId, []), sf('JcInventoryItemView', 'TYPE_ID')), ne(send(l_viewObject, jm_getTypeId, []), sf('JcDownloadableInventoryItemView', 'TYPE_ID'))), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Must have "])),
                do(send(l_stringBuffer, jm_append, ["specific TYPE_ID and not: "])),
                do(send(l_stringBuffer, jm_append, [send(send(send(l_inventoryTag, jm_getHelper, []), jm_getClass, []), jm_getName, [])])),
                throw(new('JcException', [send(l_stringBuffer, jm_toString, [])]))], []),
            ret(l_viewObject)], [
            throw(new('JcException', ["Must have parent tag."]))])]).

    
jmethod('JcInventoryItemViewParentTagHelper', i, jm_checkForValidationViewHelper, [l_helperObject],
    [nop,
        if(not(inst(l_helperObject, 'JcValidationViewHelper')), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Must have "])),
            do(send(l_stringBuffer, jm_append, ["ValidationViewHelper"])),
            do(send(l_stringBuffer, jm_append, ["and not: "])),
            do(send(l_stringBuffer, jm_append, [send(send(l_helperObject, jm_getClass, []), jm_getName, [])])),
            throw(new('JcException', [send(l_stringBuffer, jm_toString, [])]))], [])]).

