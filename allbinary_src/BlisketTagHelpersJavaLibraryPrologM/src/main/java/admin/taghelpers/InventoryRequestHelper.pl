% Generated Code Do Not Modify

jclass('JcInventoryRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_basicItemData = null, f_itemInterface = null], [], 'admin.taghelpers', class).

jmethod('JcInventoryRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcInventoryRequestHelper', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcInventoryRequestHelper', jinit_JcInventoryRequestHelper, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcInventoryRequestHelper', i, jinit_JcInventoryRequestHelper, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        local(l_inventoryTag, send(l_propertiesHashMap, jm_get, [sf('JcAbTagData', 'PARENT')])),
        local(l_itemView, send(scall('JcInventoryItemViewParentTagHelper', jm_getInstance, []), jm_getInventoryItemView, [l_inventoryTag])),
        set(fld(this, f_itemInterface), send(l_itemView, jm_getItemInterface, []))]).

    
jmethod('JcInventoryRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_dataMappingInterface, send(this, jm_getItemInterface, [])),
            local(l_values, send(l_dataMappingInterface, jm_toVector, [])),
            do(send(send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, []), jm_insert, [l_values])),
            local(l_success, "Successfully Added Product"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add item to Inventory"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insert()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcInventoryRequestHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_dataMappingInterface, send(this, jm_getItemInterface, [])),
            local(l_id, send(l_dataMappingInterface, jm_getKey, [])),
            do(send(send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, []), jm_deleteWhere, [fld(fld(this, f_basicItemData), f_ID), l_id])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Successfully Removed the item with "])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_ID)])),
            do(send(l_stringBuffer, jm_append, ["="])),
            do(send(l_stringBuffer, jm_append, [l_id])),
            do(send(l_stringBuffer, jm_append, [" from to the Inventory table"])),
            local(l_success, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to remove item with from Inventory"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_tagStrings), f_DO_START_TAG), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcInventoryRequestHelper', i, jm_update, [],
    [nop,
        try([
            do(send(this, jm_delete, [])),
            do(send(this, jm_insert, [])),
            local(l_success, "Item Successfully Updated"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed To Update Item"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcInventoryRequestHelper', i, jm_getItemInterface, [],
    [nop,
        ret(fld(this, f_itemInterface))]).

