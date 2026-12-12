% Generated Code Do Not Modify

jclass('JcNewValidationView', 'JcDownloadableInventoryItemView', ['JcValidationComponentInterface'], [], [], 'views.admin.inventory.download', class).

jmethod('JcNewValidationView', s, jclinit, [],
    [nop,
        do(scall('JcDownloadableInventoryItemView', jclinit, []))]).

    
jmethod('JcNewValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewValidationView', jinit_JcNewValidationView, [l_transformInfoInterface], false))]).

jmethod('JcNewValidationView', i, jinit_JcNewValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcDownloadableInventoryItemView', jinit_JcDownloadableInventoryItemView, [l_transformInfoInterface, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_itemInterface), new('JcBasicItem', [])),
        set(fld(this, f_downloadableItem), new('JcDownloadableItem', [send(fld(this, f_itemInterface), jm_getId, [])]))]).

    
jmethod('JcNewValidationView', i, jm_isValid, [],
    [nop,
        try([
            ret(true)], [c(['JcException'], l_e, [
            ret(false)])], none)]).

    
jmethod('JcNewValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewValidationView', i, jm_validationInfo, [],
    [nop,
        ret("Error Creating New Downloadable Item")]).

    
jmethod('JcNewValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcDownloadableInventoryItemView', jm_getTransformInfoInterface, []))]).

