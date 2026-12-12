% Generated Code Do Not Modify

jclass('JcInventorySearchProductUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_ITEM_NOT_FOUND = null], ['instance' = null], 'views.generic.inventory', class).

jmethod('JcInventorySearchProductUtil', s, jclinit, [],
    [nop,
        set(sf('JcInventorySearchProductUtil', 'instance'), new('JcInventorySearchProductUtil', []))]).

jmethod('JcInventorySearchProductUtil', s, jnew, [],
    [ret(alloc('JcInventorySearchProductUtil', jinit_JcInventorySearchProductUtil, [], false))]).

jmethod('JcInventorySearchProductUtil', i, jinit_JcInventorySearchProductUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_ITEM_NOT_FOUND), "Item Not Found.")]).

    
jmethod('JcInventorySearchProductUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInventorySearchProductUtil', 'instance'))]).

    
jmethod('JcInventorySearchProductUtil', i, jm_getProduct, [l_abeClientInformation, l_searchRequest, l_product],
    [nop,
        try([
            local(l_inventoryEntityInterface, send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, [])),
            local(l_itemInterface, send(l_inventoryEntityInterface, jm_getItem, [l_product])),
            if(ne(l_itemInterface, null), [
                local(l_viewDocumentInterface, scall('JcTransformStoreDocumentFactory', jm_getInstance, [l_searchRequest])),
                do(send(send(l_viewDocumentInterface, jm_getBaseNode, []), jm_appendChild, [send(new('JcBasicItemView', [l_itemInterface, new('JcBasicArrayListD', [])]), jm_toXmlNode, [send(l_viewDocumentInterface, jm_getDoc, [])])])),
                local(l_success, scall('JcXmlDocumentHelper', jm_toString, [send(l_viewDocumentInterface, jm_getDoc, [])])),
                local(l_outputStr, send(new('JcStoreTransformer', [l_abeClientInformation, new('JcTransformInfoHttpSearch', [l_searchRequest])]), jm_translate, [l_success])),
                ret(l_outputStr)], [
                ret(fld(this, f_ITEM_NOT_FOUND))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "getProduct", l_e]))], []),
            throw(new('JcException', ["Failed to getProduct"]))])], none)]).

