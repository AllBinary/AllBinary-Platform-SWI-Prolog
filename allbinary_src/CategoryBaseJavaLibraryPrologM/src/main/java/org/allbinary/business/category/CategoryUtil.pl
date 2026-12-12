% Generated Code Do Not Modify

jclass('JcCategoryUtil', 'JObject', [], [], [], 'org.allbinary.business.category', class).

jmethod('JcCategoryUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoryUtil', s, jnew, [],
    [ret(alloc('JcCategoryUtil', jinit_JcCategoryUtil, [], false))]).

jmethod('JcCategoryUtil', i, jinit_JcCategoryUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCategoryUtil', s, jm_getPathLevel, [l_categoryPath],
    [nop,
        local(l_count, scall('JcStringUtils', jm_countMatches, [send(l_categoryPath, jm_toString, []), fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        ret(l_count)]).

    
jmethod('JcCategoryUtil', s, jm_getNameFromNode, [l_node],
    [nop,
        local(l_attributes, send(l_node, jm_getAttributes, [])),
        local(l_attrNode, send(l_attributes, jm_getNamedItem, [fld(scall('JcCategoryData', jm_getInstance, []), f_LABEL)])),
        if(ne(l_attrNode, null), [
            ret(send(l_attrNode, jm_getValue, []))], [
            local(l_labelNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [fld(scall('JcCategoryData', jm_getInstance, []), f_LABEL), send(l_node, jm_getChildNodes, [])])),
            if(ne(l_labelNode, null), [
                ret(scall('JcDomNodeHelper', jm_getTextNodeValue, [l_labelNode]))], [])]),
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

