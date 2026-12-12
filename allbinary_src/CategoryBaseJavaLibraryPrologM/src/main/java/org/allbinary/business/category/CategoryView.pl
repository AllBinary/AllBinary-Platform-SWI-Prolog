% Generated Code Do Not Modify

jclass('JcCategoryView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_categoryInterface = null], [], 'org.allbinary.business.category', class).

jmethod('JcCategoryView', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoryView', s, jnew, [l_categoryInterface],
    [ret(alloc('JcCategoryView', jinit_JcCategoryView, [l_categoryInterface], false))]).

jmethod('JcCategoryView', i, jinit_JcCategoryView, [l_categoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryInterface), l_categoryInterface)]).

    
jmethod('JcCategoryView', i, jm_getCategoryInterface, [],
    [nop,
        ret(fld(this, f_categoryInterface))]).

    
jmethod('JcCategoryView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)])),
        local(l_childCategoryVector, send(fld(this, f_categoryInterface), jm_getChildNodes, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Children: "), str(send(l_childCategoryVector, jm_size, []))), this, "toXmlNode"]))], []),
        local(l_size, send(l_childCategoryVector, jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_anyType, send(l_childCategoryVector, jm_get, [l_i])),
            local(l_categoryPropertiesInterface, null),
            if(scall('JcInterfaceUtil', jm_isImplemented, ["CategoryPropertiesInterface", l_anyType]), [
                set(l_categoryPropertiesInterface, l_anyType)], [
                if(scall('JcInterfaceUtil', jm_isImplemented, ["CategoryInterface", l_anyType]), [
                local(l_categoryInterface, l_anyType),
                set(l_categoryPropertiesInterface, send(l_categoryInterface, jm_getProperties, []))], [
                local(l_isImpl, scall('JcInterfaceUtil', jm_viewAll, [send(l_anyType, jm_getClass, []), fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
                throw(new('JcException', [cat(str(cat(str(jesc("CategoryView found unknown object.\\n")), str("Show Testing:"))), str(l_isImpl))]))])]),
            local(l_childCategoryNode, send(new('JcCategoryPropertiesView', [l_categoryPropertiesInterface]), jm_toXmlNode, [l_document])),
            do(send(l_node, jm_appendChild, [l_childCategoryNode]))]),
        ret(l_node)]).

