% Generated Code Do Not Modify

jclass('JcEditValidationView', 'JcDownloadableInventoryItemView', ['JcValidationComponentInterface'], [f_downloadItemId = null], [], 'views.admin.inventory.download', class).

jmethod('JcEditValidationView', s, jclinit, [],
    [nop,
        do(scall('JcDownloadableInventoryItemView', jclinit, []))]).

    
jmethod('JcEditValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditValidationView', jinit_JcEditValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditValidationView', i, jinit_JcEditValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcDownloadableInventoryItemView', jinit_JcDownloadableInventoryItemView, [l_transformInfoInterface, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcEditValidationView', i, jm_getFormData, [],
    [nop,
        local(l_hashMap, send(new('JcRequestParams', [fld(this, f_request)]), jm_toHashMap, [])),
        if(eq(l_hashMap, null), [
            throw(new('JcException', ["No Request Params Found"]))], []),
        set(fld(this, f_id), send(l_hashMap, jm_get, [fld(fld(this, f_basicItemData), f_ID)])),
        set(fld(this, f_downloadItemId), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'ID')]))]).

    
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
            local(l_vector, send(l_downloadItemsEntity, jm_getForItem, [fld(this, f_id), fld(this, f_downloadItemId)])),
            if(ne(send(l_vector, jm_size, []), 1), [
                ret(false)], []),
            set(fld(this, f_downloadableItem), send(l_vector, jm_get, [0]))], [
            ret(false)]),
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
        local(l_downloadable, scall('JcInteger', jm_parseInt, [send(fld(this, f_itemInterface), jm_getDownloads, [])])),
        if(ne(l_downloadable, 0), [
            if(eq(fld(this, f_downloadableItem), null), [
                do(send(l_stringBuffer, jm_append, ["DownloadableItem does not exist for item.<br />"]))], [])], [
            do(send(l_stringBuffer, jm_append, ["Item should not have DownloadableItem.<br />"]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcEditValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcDownloadableInventoryItemView', jm_getTransformInfoInterface, []))]).

