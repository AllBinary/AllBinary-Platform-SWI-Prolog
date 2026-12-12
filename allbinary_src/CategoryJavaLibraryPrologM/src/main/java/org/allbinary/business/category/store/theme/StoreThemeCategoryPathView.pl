% Generated Code Do Not Modify

jclass('JcStoreThemeCategoryPathView', 'JcCategoryView', ['JcDomNodeInterface'], [], [], 'org.allbinary.business.category.store.theme', class).

jmethod('JcStoreThemeCategoryPathView', s, jclinit, [],
    [nop,
        do(scall('JcCategoryView', jclinit, []))]).

    
jmethod('JcStoreThemeCategoryPathView', s, jnew, [l_categoryInterface],
    [ret(alloc('JcStoreThemeCategoryPathView', jinit_JcStoreThemeCategoryPathView, [l_categoryInterface], false))]).

jmethod('JcStoreThemeCategoryPathView', i, jinit_JcStoreThemeCategoryPathView, [l_categoryInterface],
    [nop,
        do(nv(this, 'JcCategoryView', jinit_JcCategoryView, [l_categoryInterface]))]).

    
jmethod('JcStoreThemeCategoryPathView', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcCategoryView', jm_toXmlNode, [l_document]))], []),
        local(l_node, sup(this, 'JcCategoryView', jm_toXmlNode, [l_document])),
        local(l_storeThemeCategoryInterface, send(this, jm_getCategoryInterface, [])),
        local(l_themeArray, send(send(l_storeThemeCategoryInterface, jm_getThemes, []), jm_toArray, [])),
        local(l_size, alen(l_themeArray)),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_themeValidation, idx(l_themeArray, l_i)),
            local(l_domNodeInterface, new('JcThemePropertiesView', [l_themeValidation])),
            do(send(l_node, jm_appendChild, [send(l_domNodeInterface, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

