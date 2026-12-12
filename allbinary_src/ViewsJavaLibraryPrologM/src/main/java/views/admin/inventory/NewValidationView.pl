% Generated Code Do Not Modify

jclass('JcNewValidationView', 'JcInventoryItemView', ['JcValidationComponentInterface'], [], [], 'views.admin.inventory', class).

jmethod('JcNewValidationView', s, jclinit, [],
    [nop,
        do(scall('JcInventoryItemView', jclinit, []))]).

    
jmethod('JcNewValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewValidationView', jinit_JcNewValidationView, [l_transformInfoInterface], false))]).

jmethod('JcNewValidationView', i, jinit_JcNewValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcInventoryItemView', jinit_JcInventoryItemView, [l_transformInfoInterface, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_itemInterface), new('JcBasicItem', []))]).

    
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
        ret("Error Creating New Item")]).

    
jmethod('JcNewValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcInventoryItemView', jm_getTransformInfoInterface, []))]).

