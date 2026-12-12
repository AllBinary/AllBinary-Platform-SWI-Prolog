% Generated Code Do Not Modify

jclass('JcThemesValidation', 'JcValidation', ['JcDomNodeInterface'], [f_themeVector = null], [], 'org.allbinary.logic.visual.theme', class).

jmethod('JcThemesValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcThemesValidation', s, jnew, [],
    [ret(alloc('JcThemesValidation', jinit_JcThemesValidation, [], false))]).

jmethod('JcThemesValidation', i, jinit_JcThemesValidation, [],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_themeVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcThemesValidation', s, jnew, [l_node],
    [ret(alloc('JcThemesValidation', jinit_JcThemesValidation, [l_node], false))]).

jmethod('JcThemesValidation', i, jinit_JcThemesValidation, [l_node],
    [ret(overload(this, [jinit_JcThemesValidation__1, jinit_JcThemesValidation__2], [['L:JcNode'], ['L:JcHashMap']], [l_node]))]).

jmethod('JcThemesValidation', i, jinit_JcThemesValidation__1, [l_node],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, []))]).

    
jmethod('JcThemesValidation', i, jinit_JcThemesValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, []))]).

    
jmethod('JcThemesValidation', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcThemesValidation', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

    
jmethod('JcThemesValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcThemesValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcThemesValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [fld(scall('JcThemesData', jm_getInstance, []), f_NAME)])),
        local(l_size, send(fld(this, f_themeVector), jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_themeDomNodeInterface, send(fld(this, f_themeVector), jm_get, [l_i])),
            do(send(l_node, jm_appendChild, [send(l_themeDomNodeInterface, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

