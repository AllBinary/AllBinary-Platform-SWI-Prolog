% Generated Code Do Not Modify

jclass('JcStoreThemeCategoryPathValidationView', 'JcStoreThemeCategoryPathView', ['JcValidationInterface'], [], [], 'org.allbinary.business.category.store.theme', class).

jmethod('JcStoreThemeCategoryPathValidationView', s, jclinit, [],
    [nop,
        do(scall('JcStoreThemeCategoryPathView', jclinit, []))]).

    
jmethod('JcStoreThemeCategoryPathValidationView', s, jnew, [l_categoryInterface],
    [ret(alloc('JcStoreThemeCategoryPathValidationView', jinit_JcStoreThemeCategoryPathValidationView, [l_categoryInterface], false))]).

jmethod('JcStoreThemeCategoryPathValidationView', i, jinit_JcStoreThemeCategoryPathValidationView, [l_categoryInterface],
    [nop,
        do(nv(this, 'JcStoreThemeCategoryPathView', jinit_JcStoreThemeCategoryPathView, [l_categoryInterface]))]).

    
jmethod('JcStoreThemeCategoryPathValidationView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcStoreThemeCategoryPathValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcStoreThemeCategoryPathValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcStoreThemeCategoryPathValidationView', i, jm_validationInfo, [],
    [nop,
        ret("Error")]).

