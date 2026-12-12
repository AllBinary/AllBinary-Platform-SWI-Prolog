% Generated Code Do Not Modify

jclass('JcStoreThemeCategoryValidationView', 'JcStoreThemeCategoryView', ['JcValidationInterface'], [], [], 'org.allbinary.business.category.store.theme', class).

jmethod('JcStoreThemeCategoryValidationView', s, jclinit, [],
    [nop,
        do(scall('JcStoreThemeCategoryView', jclinit, []))]).

    
jmethod('JcStoreThemeCategoryValidationView', s, jnew, [l_categoryInterface],
    [ret(alloc('JcStoreThemeCategoryValidationView', jinit_JcStoreThemeCategoryValidationView, [l_categoryInterface], false))]).

jmethod('JcStoreThemeCategoryValidationView', i, jinit_JcStoreThemeCategoryValidationView, [l_categoryInterface],
    [nop,
        do(nv(this, 'JcStoreThemeCategoryView', jinit_JcStoreThemeCategoryView, [l_categoryInterface]))]).

    
jmethod('JcStoreThemeCategoryValidationView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcStoreThemeCategoryValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcStoreThemeCategoryValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcStoreThemeCategoryValidationView', i, jm_validationInfo, [],
    [nop,
        ret("Error")]).

