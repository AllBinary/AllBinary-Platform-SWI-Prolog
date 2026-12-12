% Generated Code Do Not Modify

jclass('JcTitleBodyValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null, f_body = null, f_titleValidation = null], [], 'org.allbinary.logic.visual.transform.template.customizer.bodies.title', class).

jmethod('JcTitleBodyValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcTitleBodyValidation', s, jnew, [],
    [ret(alloc('JcTitleBodyValidation', jinit_JcTitleBodyValidation, [], false))]).

jmethod('JcTitleBodyValidation', i, jinit_JcTitleBodyValidation, [],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_body), fld(l_stringUtil, f_EMPTY_STRING)),
        set(fld(this, f_titleValidation), new('JcTitleNotRequiredValidation', []))]).

    
jmethod('JcTitleBodyValidation', s, jnew, [l_document],
    [ret(alloc('JcTitleBodyValidation', jinit_JcTitleBodyValidation, [l_document], false))]).

jmethod('JcTitleBodyValidation', i, jinit_JcTitleBodyValidation, [l_document],
    [ret(overload(this, [jinit_JcTitleBodyValidation__1, jinit_JcTitleBodyValidation__2], [['L:JcDocument'], ['L:JcHashMap']], [l_document]))]).

jmethod('JcTitleBodyValidation', i, jinit_JcTitleBodyValidation__1, [l_document],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, "Constructor(document)"]))], []),
        local(l_nodeList, send(l_document, jm_getElementsByTagName, [fld(scall('JcBodyData', jm_getInstance, []), f_NAME)])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_aBodyNode, send(l_nodeList, jm_item, [l_index])),
            local(l_aBodyValueNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDomData', 'VALUE'), send(l_aBodyNode, jm_getChildNodes, [])])),
            set(fld(this, f_body), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_aBodyValueNode])),
            local(l_titleNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcTitleData', jm_getInstance, []), f_NAME), send(l_aBodyNode, jm_getChildNodes, [])])),
            set(fld(this, f_titleValidation), new('JcTitleNotRequiredValidation', [l_titleNode])),
            if(cmp(gt, l_index, 1), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["To Many Body Nodes", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])], [])])]).

    
jmethod('JcTitleBodyValidation', i, jinit_JcTitleBodyValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "Constructor(hashmap)"]))], []),
        do(send(this, jm_getFormData, [l_hashMap]))]).

    
jmethod('JcTitleBodyValidation', i, jm_getFormData, [l_hashMap],
    [nop,
        set(fld(this, f_body), send(l_hashMap, jm_get, [fld(scall('JcBodyData', jm_getInstance, []), f_NAME)])),
        set(fld(this, f_titleValidation), new('JcTitleNotRequiredValidation', [l_hashMap]))]).

    
jmethod('JcTitleBodyValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["TitleBodyValidation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidNotRequired, [fld(this, f_body), fld(scall('JcBodyData', jm_getInstance, []), f_MIN), sf('JcAbSqlData', 'MAXBLOB')])), [
                set(l_isValid, false)], []),
            if(not(send(send(fld(this, f_titleValidation), jm_isValid, []), jm_booleanValue, [])), [
                set(l_isValid, false)], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("TitleBodyValidation: "), str(l_isValid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcTitleBodyValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            block([
                do(send(l_stringBuffer, jm_append, ["Error: Data submitted is < "])),
                do(send(l_stringBuffer, jm_appendint, [fld(scall('JcBodyData', jm_getInstance, []), f_MIN)])),
                do(send(l_stringBuffer, jm_append, [" or > "])),
                do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXBLOB')]))]),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcTitleBodyValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcTitleBodyValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcTitleBodyValidation', i, jm_toXmlNode, [l_document],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Title Body: "), str(fld(this, f_body))), this, "toXmlNode(document)"]))], []),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcBodyData', jm_getInstance, []), f_NAME), fld(this, f_body)])),
        do(send(l_node, jm_appendChild, [send(fld(this, f_titleValidation), jm_toXmlNode, [l_document])])),
        ret(l_node)]).

