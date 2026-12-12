% Generated Code Do Not Modify

jclass('JcCustomUriTransformView', 'JObject', ['JcTransformInterface'], [f_logUtil = null, f_commonStrings = null, f_abeClientInformation = null, f_transformInfoInterface = null, f_transformDocumentInterface = null, f_NO_TYPE = 0], [], 'views', class).

jmethod('JcCustomUriTransformView', s, jclinit, [],
    [nop]).

    
jmethod('JcCustomUriTransformView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcCustomUriTransformView', jinit_JcCustomUriTransformView, [l_transformInfoInterface], false))]).

jmethod('JcCustomUriTransformView', i, jinit_JcCustomUriTransformView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_NO_TYPE), 0),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        do(send(this, jm_setTransformInfoInterface, [l_transformInfoInterface])),
        do(send(this, jm_setTransformDocumentInterface, [scall('JcTransformDocumentFactory', jm_getInstance, [])]))]).

    
jmethod('JcCustomUriTransformView', i, jm_getTypeId, [],
    [nop,
        ret(fld(this, f_NO_TYPE))]).

    
jmethod('JcCustomUriTransformView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(fld(this, f_transformInfoInterface))]).

    
jmethod('JcCustomUriTransformView', i, jm_setTransformInfoInterface, [l_transformInfoInterface],
    [nop,
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface)]).

    
jmethod('JcCustomUriTransformView', i, jm_getTransformDocumentInterface, [],
    [nop,
        ret(fld(this, f_transformDocumentInterface))]).

    
jmethod('JcCustomUriTransformView', i, jm_setTransformDocumentInterface, [l_transformDocumentInterface],
    [nop,
        set(fld(this, f_transformDocumentInterface), l_transformDocumentInterface)]).

    
jmethod('JcCustomUriTransformView', i, jm_toXmlDoc, [],
    [nop,
        ret(send(fld(this, f_transformDocumentInterface), jm_getDoc, []))]).

    
jmethod('JcCustomUriTransformView', i, jm_getDoc, [],
    [nop,
        local(l_document, send(send(this, jm_getTransformInfoInterface, []), jm_getDataDocument, [])),
        local(l_dataNode, send(send(send(this, jm_getTransformDocumentInterface, []), jm_getDoc, []), jm_importNode, [send(l_document, jm_getFirstChild, []), true])),
        if(ne(l_dataNode, null), [
            do(send(send(send(this, jm_getTransformDocumentInterface, []), jm_getBaseNode, []), jm_appendChild, [l_dataNode]))], []),
        ret(send(send(this, jm_getTransformDocumentInterface, []), jm_getDoc, []))]).

    
jmethod('JcCustomUriTransformView', i, jm_view, [],
    [nop,
        try([
            local(l_success, scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_getDoc, [])])),
            local(l_result, send(new('JcTransformInfoCustomUriTransformer', [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, [])]), jm_translate, [l_success])),
            ret(l_result)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

