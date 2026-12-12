% Generated Code Do Not Modify

jclass('JcEditValidationView', 'JcInventoryItemView', ['JcValidationComponentInterface'], [f_id = null], [], 'views.admin.inventory', class).

jmethod('JcEditValidationView', s, jclinit, [],
    [nop,
        do(scall('JcInventoryItemView', jclinit, []))]).

    
jmethod('JcEditValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditValidationView', jinit_JcEditValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditValidationView', i, jinit_JcEditValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcInventoryItemView', jinit_JcInventoryItemView, [l_transformInfoInterface, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcEditValidationView', i, jm_getFormData, [],
    [nop,
        local(l_hashMap, send(new('JcRequestParams', [fld(this, f_request)]), jm_toHashMap, [])),
        if(eq(l_hashMap, null), [
            throw(new('JcException', ["No Request Params Found"]))], []),
        set(fld(this, f_id), send(l_hashMap, jm_get, [fld(fld(this, f_basicItemData), f_ID)]))]).

    
jmethod('JcEditValidationView', i, jm_isValid, [],
    [nop,
        if(or(eq(fld(this, f_id), null), not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [fld(this, f_id)]))), [
            ret(false)], []),
        set(fld(this, f_itemInterface), send(send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, []), jm_getItem, [fld(this, f_id)])),
        if(eq(fld(this, f_itemInterface), null), [
            ret(false)], []),
        local(l_downloadable, scall('JcInteger', jm_parseInt, [send(fld(this, f_itemInterface), jm_getDownloads, [])])),
        if(ne(l_downloadable, 0), [
            local(l_downloadItemsEntity, send(scall('JcDownloadItemsEntityFactory', jm_getInstance, []), jm_getDownloadItemsEntityInstance, [])),
            set(fld(this, f_downloadableItemVector), send(l_downloadItemsEntity, jm_getForItem, [send(fld(this, f_itemInterface), jm_getId, [])]))], []),
        ret(true)]).

    
jmethod('JcEditValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditValidationView', i, jm_validationInfo, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(or(eq(fld(this, f_id), null), not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [fld(this, f_id)]))), [
            do(send(l_stringBuffer, jm_append, ["Id is not valid.<br />"]))], []),
        if(eq(send(send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, []), jm_getItem, [fld(this, f_id)]), null), [
            do(send(l_stringBuffer, jm_append, ["Item does not exist.<br />"]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcEditValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcInventoryItemView', jm_getTransformInfoInterface, []))]).

