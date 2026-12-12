% Generated Code Do Not Modify

jclass('JcInventoryView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_InventoryView = null], [], 'views.generic.inventory', class).

jmethod('JcInventoryView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcInventoryView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInventoryView', jinit_JcInventoryView, [l_transformInfoInterface], false))]).

jmethod('JcInventoryView', i, jinit_JcInventoryView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InventoryView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcInventoryView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_InventoryView), jm_putF, ["Starting", this, "toXmlNode"]))], []),
            local(l_inventoryEntityInterface, send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, [])),
            local(l_inventoryNode, send(l_document, jm_createElement, [sf('JcInventoryData', 'INVENTORY')])),
            local(l_itemVector, send(l_inventoryEntityInterface, jm_getItems, [scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])])])),
            do(send(l_inventoryNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcSearchData', 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE'), send(send(l_itemVector, jm_size, []), jm_toString, [])])])),
            local(l_size, send(l_itemVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_itemInterface, send(l_itemVector, jm_get, [l_index])),
                if(ne(l_itemInterface, null), [
                    local(l_node, send(new('JcBasicItemView', [l_itemInterface, new('JcBasicArrayListD', [])]), jm_toXmlNode, [l_document])),
                    do(send(l_inventoryNode, jm_appendChild, [l_node]))], [
                    do(send(fld(this, f_logUtil_InventoryView), jm_putF, ["Inventory", this, "toXmlNode"]))])]),
            ret(l_inventoryNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InventoryView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcInventoryView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcInventoryView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to view Inventory"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_InventoryView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            ret(l_error)])], none)]).

