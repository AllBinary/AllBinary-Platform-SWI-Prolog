% Generated Code Do Not Modify

jclass('JcCategoryPropertiesView', 'JObject', ['JcDomNodeInterface'], [f_categoryPropertiesInterface = null], [], 'org.allbinary.business.category.properties', class).

jmethod('JcCategoryPropertiesView', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoryPropertiesView', s, jnew, [l_categoryPropertiesInterface],
    [ret(alloc('JcCategoryPropertiesView', jinit_JcCategoryPropertiesView, [l_categoryPropertiesInterface], false))]).

jmethod('JcCategoryPropertiesView', i, jinit_JcCategoryPropertiesView, [l_categoryPropertiesInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_categoryPropertiesInterface), l_categoryPropertiesInterface)]).

    
jmethod('JcCategoryPropertiesView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_categoryNode, send(l_document, jm_createElement, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)])),
        local(l_newCategoryNode, l_categoryNode),
        do(send(l_newCategoryNode, jm_setAttribute, [fld(scall('JcCategoryData', jm_getInstance, []), f_LABEL), send(fld(this, f_categoryPropertiesInterface), jm_getValue, [])])),
        ret(l_categoryNode)]).

