% Generated Code Do Not Modify

jclass('JcCategoriesView', 'JObject', ['JcDomNodeInterface'], [f_categoryInterface = null], [], 'org.allbinary.business.category', class).

jmethod('JcCategoriesView', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoriesView', s, jnew, [l_categoryInterface],
    [ret(alloc('JcCategoriesView', jinit_JcCategoriesView, [l_categoryInterface], false))]).

jmethod('JcCategoriesView', i, jinit_JcCategoriesView, [l_categoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_categoryInterface), l_categoryInterface)]).

    
jmethod('JcCategoriesView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(new('JcCategoryView', [fld(this, f_categoryInterface)]), jm_toXmlNode, [l_document])),
        local(l_childArray, send(send(fld(this, f_categoryInterface), jm_getChildNodes, []), jm_toArray, [])),
        local(l_size, alen(l_childArray)),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_childCategoryInterface, idx(l_childArray, l_i)),
            local(l_childCategoryNode, send(new('JcCategoriesView', [l_childCategoryInterface]), jm_toXmlNode, [l_document])),
            do(send(l_node, jm_appendChild, [l_childCategoryNode]))]),
        ret(l_node)]).

