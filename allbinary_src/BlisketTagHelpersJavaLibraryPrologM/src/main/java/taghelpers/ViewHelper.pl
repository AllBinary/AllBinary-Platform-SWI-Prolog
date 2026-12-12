% Generated Code Do Not Modify

jclass('JcViewHelper', 'JObject', ['JcTransformInterface'], [f_logUtil = null, f_commonStrings = null, f_abeClientInformation = null, f_componentInterface = null, f_NO_TYPE = 0], [], 'taghelpers', class).

jmethod('JcViewHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcViewHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcViewHelper', jinit_JcViewHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcViewHelper', i, jinit_JcViewHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_NO_TYPE), 0),
        set(fld(this, f_componentInterface), send(scall('JcTransformFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_hashMap, l_pageContext]))]).

    
jmethod('JcViewHelper', i, jm_getTypeId, [],
    [nop,
        ret(fld(this, f_NO_TYPE))]).

    
jmethod('JcViewHelper', i, jm_view, [],
    [nop,
        try([
            ret(send(fld(this, f_componentInterface), jm_view, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to View: "),
            if(ne(fld(this, f_componentInterface), null), [
                set(l_error, cat(str(l_error), str(send(send(fld(this, f_componentInterface), jm_getClass, []), jm_getName, []))))], [
                set(l_error, cat(str(l_error), str("Unknown")))]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcViewHelper', i, jm_toXmlDoc, [],
    [nop,
        try([
            throw(new('JcException', [cat(str("Hmm: "), str(send(send(fld(this, f_componentInterface), jm_getTransformDocumentInterface, []), jm_getDoc, [])))]))], [c(['JcException'], l_e, [
            local(l_error, "Failed to View: "),
            if(ne(fld(this, f_componentInterface), null), [
                set(l_error, cat(str(l_error), str(send(send(fld(this, f_componentInterface), jm_getClass, []), jm_getName, []))))], [
                set(l_error, cat(str(l_error), str("Unknown")))]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcViewHelper', i, jm_getViewObject, [],
    [nop,
        ret(fld(this, f_componentInterface))]).

    
jmethod('JcViewHelper', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(send(fld(this, f_componentInterface), jm_getTransformInfoInterface, []))]).

    
jmethod('JcViewHelper', i, jm_getTransformDocumentInterface, [],
    [nop,
        ret(null)]).

    
jmethod('JcViewHelper', i, jm_setTransformDocumentInterface, [l_viewDocumentInterface],
    [nop,
        ret]).

