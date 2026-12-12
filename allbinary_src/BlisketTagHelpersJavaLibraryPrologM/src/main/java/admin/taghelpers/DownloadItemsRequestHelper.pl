% Generated Code Do Not Modify

jclass('JcDownloadItemsRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_downloadableItem = null], [], 'admin.taghelpers', class).

jmethod('JcDownloadItemsRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcDownloadItemsRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcDownloadItemsRequestHelper', jinit_JcDownloadItemsRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcDownloadItemsRequestHelper', i, jinit_JcDownloadItemsRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_inventoryTag, send(l_hashMap, jm_get, [sf('JcAbTagData', 'PARENT')])),
        local(l_inventoryItemViewParentTagHelper, scall('JcInventoryItemViewParentTagHelper', jm_getInstance, [])),
        local(l_downloadableInventoryItemView, send(l_inventoryItemViewParentTagHelper, jm_getDownloadableInventoryItemView, [l_inventoryTag])),
        set(fld(this, f_downloadableItem), send(l_downloadableInventoryItemView, jm_getDownloadableItem, []))]).

    
jmethod('JcDownloadItemsRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_vector, send(fld(this, f_downloadableItem), jm_toVector, [])),
            do(send(send(scall('JcDownloadItemsEntityFactory', jm_getInstance, []), jm_getDownloadItemsEntityInstance, []), jm_insert, [l_vector])),
            local(l_success, cat(str(cat(str("Successfully inserted "), str(send(fld(this, f_downloadableItem), jm_getId, [])))), str(" into downloaditems table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str(cat(str("Failed to insert "), str(send(fld(this, f_downloadableItem), jm_getId, [])))), str(" into downloaditems table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "inserts()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcDownloadItemsRequestHelper', i, jm_delete, [],
    [nop,
        try([
            do(send(send(scall('JcDownloadItemsEntityFactory', jm_getInstance, []), jm_getDownloadItemsEntityInstance, []), jm_delete, [send(fld(this, f_downloadableItem), jm_getId, [])])),
            local(l_success, "Successfully deleted"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcDownloadItemsRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Update Successful"),
            local(l_values, send(fld(this, f_downloadableItem), jm_toHashMap, [])),
            do(send(send(scall('JcDownloadItemsEntityFactory', jm_getInstance, []), jm_getDownloadItemsEntityInstance, []), jm_update, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(send(fld(this, f_downloadableItem), jm_getId, [])), str(fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)))), str(l_success)), this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str("Failed to update: "), str(send(fld(this, f_downloadableItem), jm_getId, [])))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

