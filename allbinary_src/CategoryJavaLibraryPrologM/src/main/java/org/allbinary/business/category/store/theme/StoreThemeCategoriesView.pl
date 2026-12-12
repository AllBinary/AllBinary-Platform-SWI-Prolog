% Generated Code Do Not Modify

jclass('JcStoreThemeCategoriesView', 'JObject', ['JcDomNodeInterface'], [f_categoryInterface = null], [], 'org.allbinary.business.category.store.theme', class).

jmethod('JcStoreThemeCategoriesView', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreThemeCategoriesView', s, jnew, [l_categoryInterface],
    [ret(alloc('JcStoreThemeCategoriesView', jinit_JcStoreThemeCategoriesView, [l_categoryInterface], false))]).

jmethod('JcStoreThemeCategoriesView', i, jinit_JcStoreThemeCategoriesView, [l_categoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_categoryInterface), l_categoryInterface)]).

    
jmethod('JcStoreThemeCategoriesView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(new('JcStoreThemeCategoryView', [fld(this, f_categoryInterface)]), jm_toXmlNode, [l_document])),
        local(l_childArray, send(send(fld(this, f_categoryInterface), jm_getChildNodes, []), jm_toArray, [])),
        local(l_size, alen(l_childArray)),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_childCategoryInterface, idx(l_childArray, l_i)),
            local(l_childCategoryNode, send(new('JcStoreThemeCategoriesView', [l_childCategoryInterface]), jm_toXmlNode, [l_document])),
            do(send(l_node, jm_appendChild, [l_childCategoryNode]))]),
        ret(l_node)]).

