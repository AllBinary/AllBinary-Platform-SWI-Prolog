% Generated Code Do Not Modify

jclass('JcStoreThemeCategoryView', 'JcCategoryView', ['JcDomNodeInterface'], [], [], 'org.allbinary.business.category.store.theme', class).

jmethod('JcStoreThemeCategoryView', s, jclinit, [],
    [nop,
        do(scall('JcCategoryView', jclinit, []))]).

    
jmethod('JcStoreThemeCategoryView', s, jnew, [l_categoryInterface],
    [ret(alloc('JcStoreThemeCategoryView', jinit_JcStoreThemeCategoryView, [l_categoryInterface], false))]).

jmethod('JcStoreThemeCategoryView', i, jinit_JcStoreThemeCategoryView, [l_categoryInterface],
    [nop,
        do(nv(this, 'JcCategoryView', jinit_JcCategoryView, [l_categoryInterface]))]).

    
jmethod('JcStoreThemeCategoryView', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcCategoryView', jm_toXmlNode, [l_document]))], []),
        local(l_node, sup(this, 'JcCategoryView', jm_toXmlNode, [l_document])),
        local(l_storeThemeCategoryInterface, send(this, jm_getCategoryInterface, [])),
        local(l_themeValidationArray, send(send(l_storeThemeCategoryInterface, jm_getThemes, []), jm_toArray, [])),
        do(scall('JcArrays', jm_sort, [l_themeValidationArray, new('JcThemeComparator', [])])),
        local(l_size, alen(l_themeValidationArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_themeValidation, idx(l_themeValidationArray, l_index)),
            do(send(l_node, jm_appendChild, [send(l_themeValidation, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

