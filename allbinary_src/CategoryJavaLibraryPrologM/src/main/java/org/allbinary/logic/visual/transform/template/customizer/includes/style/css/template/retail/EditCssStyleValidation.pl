% Generated Code Do Not Modify

jclass('JcEditCssStyleValidation', 'JcCssStyleValidation', ['JcValidationInterface', 'JcDomNodeInterface'], [], [], 'org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail', class).

jmethod('JcEditCssStyleValidation', s, jclinit, [],
    [nop,
        do(scall('JcCssStyleValidation', jclinit, []))]).

    
jmethod('JcEditCssStyleValidation', s, jnew, [],
    [ret(alloc('JcEditCssStyleValidation', jinit_JcEditCssStyleValidation, [], false))]).

jmethod('JcEditCssStyleValidation', i, jinit_JcEditCssStyleValidation, [],
    [nop,
        do(nv(this, 'JcCssStyleValidation', jinit_JcCssStyleValidation, []))]).

    
jmethod('JcEditCssStyleValidation', s, jnew, [l_document],
    [ret(alloc('JcEditCssStyleValidation', jinit_JcEditCssStyleValidation, [l_document], false))]).

jmethod('JcEditCssStyleValidation', i, jinit_JcEditCssStyleValidation, [l_document],
    [ret(overload(this, [jinit_JcEditCssStyleValidation__1, jinit_JcEditCssStyleValidation__2], [['L:JcDocument'], ['L:JcHashMap']], [l_document]))]).

jmethod('JcEditCssStyleValidation', i, jinit_JcEditCssStyleValidation__1, [l_document],
    [nop,
        do(nv(this, 'JcCssStyleValidation', jinit_JcCssStyleValidation, [l_document]))]).

    
jmethod('JcEditCssStyleValidation', i, jinit_JcEditCssStyleValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcCssStyleValidation', jinit_JcCssStyleValidation, [l_hashMap]))]).

    
jmethod('JcEditCssStyleValidation', i, jm_isValid, [],
    [nop,
        ret(sup(this, 'JcCssStyleValidation', jm_isValid, []))]).

    
jmethod('JcEditCssStyleValidation', i, jm_validationInfo, [],
    [nop,
        ret(sup(this, 'JcCssStyleValidation', jm_validationInfo, []))]).

    
jmethod('JcEditCssStyleValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditCssStyleValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcCssStyleValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcEditCssStyleValidation', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcCssStyleValidation', jm_toXmlNode, [l_document]))], []),
        local(l_node, send(l_document, jm_createElement, [fld(scall('JcStylesData', jm_getInstance, []), f_NAME)])),
        local(l_styleNode, send(l_document, jm_createElement, [fld(scall('JcStyleData', jm_getInstance, []), f_NAME)])),
        do(send(l_node, jm_appendChild, [l_styleNode])),
        do(send(l_styleNode, jm_appendChild, [send(new('JcColorsView', []), jm_toXmlNode, [l_document])])),
        local(l_size, send(fld(this, f_cssStyleElementVector), jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_styleDomNodeInterface, send(fld(this, f_cssStyleElementVector), jm_get, [l_i])),
            do(send(l_styleNode, jm_appendChild, [send(l_styleDomNodeInterface, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

