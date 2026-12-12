% Generated Code Do Not Modify

jclass('JcLogoValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null, f_logoFileItem = null, f_logoAbPath = null, f_logoFile = null, f_isFile = false], [], 'org.allbinary.logic.visual.transform.template.customizer.widgets.logo', class).

jmethod('JcLogoValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcLogoValidation', s, jnew, [],
    [ret(alloc('JcLogoValidation', jinit_JcLogoValidation, [], false))]).

jmethod('JcLogoValidation', i, jinit_JcLogoValidation, [],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isFile), false),
        set(fld(this, f_logoAbPath), null),
        set(fld(this, f_logoFile), null)]).

    
jmethod('JcLogoValidation', s, jnew, [l_node],
    [ret(alloc('JcLogoValidation', jinit_JcLogoValidation, [l_node], false))]).

jmethod('JcLogoValidation', i, jinit_JcLogoValidation, [l_node],
    [ret(overload(this, [jinit_JcLogoValidation__1, jinit_JcLogoValidation__2], [['L:JcNode'], ['L:JcHashMap']], [l_node]))]).

jmethod('JcLogoValidation', i, jinit_JcLogoValidation__1, [l_node],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isFile), false),
        set(fld(this, f_logoAbPath), new('JcAbPath', [send(scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGEPATH), send(l_node, jm_getChildNodes, [])]), jm_getNodeValue, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_logoFile), send(scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGEFILENAME), send(l_node, jm_getChildNodes, [])]), jm_getNodeValue, []))]).

    
jmethod('JcLogoValidation', i, jinit_JcLogoValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isFile), true),
        do(send(this, jm_getFormData, [l_hashMap]))]).

    
jmethod('JcLogoValidation', i, jm_getFormData, [l_hashMap],
    [nop,
        set(fld(this, f_logoFileItem), send(l_hashMap, jm_get, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGE)])),
        set(fld(this, f_logoAbPath), new('JcAbPath', [send(l_hashMap, jm_get, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGEPATH)]), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        if(ne(fld(this, f_logoFileItem), null), [
            set(fld(this, f_logoFile), send(scall('JcHttpRequestUtil', jm_getInstance, []), jm_generateFileName, [send(fld(this, f_logoFileItem), jm_getName, [])]))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["HashMap: "])),
            do(send(l_stringBuffer, jm_append, [send(l_hashMap, jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nLogoFileName: ")])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_logoFile)])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "getFormData()"]))], [])]).

    
jmethod('JcLogoValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            local(l_fileData, scall('JcFileData', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["LogoValidation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [send(fld(this, f_logoAbPath), jm_toString, []), 0, 512])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("logoPath is invalid: "), str(send(fld(this, f_logoAbPath), jm_toString, []))), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [fld(this, f_logoFile), fld(l_fileData, f_MINLEN), fld(l_fileData, f_MAXLEN)])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("logoFile is invalid: "), str(fld(this, f_logoFile))), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            if(fld(this, f_isFile), [
                if(eq(fld(this, f_logoFileItem), null), [
                    ret(false)], []),
                if(or(cmp(gt, send(fld(this, f_logoFileItem), jm_getSize, []), fld(l_fileData, f_MAXIMAGEFILESIZE)), cmp(lt, send(fld(this, f_logoFileItem), jm_getSize, []), fld(l_fileData, f_MINIMAGEFILESIZE))), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Image File Is Not The Right Size. "), str(fld(l_fileData, f_MINIMAGEFILESIZE)))), str("< > "))), str(fld(l_fileData, f_MAXIMAGEFILESIZE))), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                    ret(false)], [])], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Logo Validation: "), str(l_valid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcLogoValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Logo is not valid."])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcLogoValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcLogoValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcLogoValidation', i, jm_toHashMap, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGE), fld(l_stringUtil, f_EMPTY_STRING)])),
        if(ne(fld(this, f_logoFile), null), [
            do(send(l_hashMap, jm_put, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGEPATH), send(fld(this, f_logoAbPath), jm_toString, [])])),
            do(send(l_hashMap, jm_put, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGEFILENAME), fld(this, f_logoFile)]))], [
            do(send(l_hashMap, jm_put, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGEPATH), null])),
            do(send(l_hashMap, jm_put, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGEFILENAME), fld(this, f_logoFile)]))]),
        ret(l_hashMap)]).

    
jmethod('JcLogoValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(this, jm_toHashMap, [])),
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcLogoData', jm_getInstance, []), f_NAME), l_hashMap]))]).

    
jmethod('JcLogoValidation', i, jm_processLogoFile, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Processing logoFile: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_logoAbPath), jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_logoFile)])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "processLogoFile()"]))], []),
        do(send(new('JcLogoImageFileUtil', [fld(this, f_logoAbPath), fld(this, f_logoFile)]), jm_saveFiles, [fld(this, f_logoFileItem)]))]).

