% Generated Code Do Not Modify

jclass('JcAutoValidationInventoryView', 'JcInventoryView', ['JcValidationComponentInterface'], [], [], 'views.generic.inventory', class).

jmethod('JcAutoValidationInventoryView', s, jclinit, [],
    [nop,
        do(scall('JcInventoryView', jclinit, []))]).

    
jmethod('JcAutoValidationInventoryView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAutoValidationInventoryView', jinit_JcAutoValidationInventoryView, [l_transformInfoInterface], false))]).

jmethod('JcAutoValidationInventoryView', i, jinit_JcAutoValidationInventoryView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcInventoryView', jinit_JcInventoryView, [l_transformInfoInterface]))]).

    
jmethod('JcAutoValidationInventoryView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcAutoValidationInventoryView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcAutoValidationInventoryView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcAutoValidationInventoryView', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

    
jmethod('JcAutoValidationInventoryView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcInventoryView', jm_getTransformInfoInterface, []))]).

