% Generated Code Do Not Modify

jclass('JcAutoSearchValidationInventoryView', 'JcInventorySearch', [], [], [], 'views.generic.inventory', class).

jmethod('JcAutoSearchValidationInventoryView', s, jclinit, [],
    [nop,
        do(scall('JcInventorySearch', jclinit, []))]).

    
jmethod('JcAutoSearchValidationInventoryView', s, jnew, [l_searchRequest],
    [ret(alloc('JcAutoSearchValidationInventoryView', jinit_JcAutoSearchValidationInventoryView, [l_searchRequest], false))]).

jmethod('JcAutoSearchValidationInventoryView', i, jinit_JcAutoSearchValidationInventoryView, [l_searchRequest],
    [nop,
        do(nv(this, 'JcInventorySearch', jinit_JcInventorySearch, [l_searchRequest]))]).

    
jmethod('JcAutoSearchValidationInventoryView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcAutoSearchValidationInventoryView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcAutoSearchValidationInventoryView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcAutoSearchValidationInventoryView', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

