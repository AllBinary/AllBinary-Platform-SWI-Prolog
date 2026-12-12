% Generated Code Do Not Modify

jclass('JcHttpComponentView', 'JcTransformInfoHttpComposite', ['JcTransformInterface'], [f_logUtil_HttpComponentView = null, f_abeClientInformation = null, f_domNodeInterfaceVector = null, f_transformDocumentInterface = null, f_NO_TYPE = 0], [], 'views', class).

jmethod('JcHttpComponentView', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoHttpComposite', jclinit, []))]).

    
jmethod('JcHttpComponentView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcHttpComponentView', jinit_JcHttpComponentView, [l_transformInfoInterface], false))]).

jmethod('JcHttpComponentView', i, jinit_JcHttpComponentView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTransformInfoHttpComposite', jinit_JcTransformInfoHttpComposite, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_HttpComponentView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_NO_TYPE), 0),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_HttpComponentView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        set(fld(this, f_domNodeInterfaceVector), new('JcBasicArrayListD', [])),
        do(send(this, jm_setTransformDocumentInterface, [scall('JcTransformHttpRequestDocumentFactory', jm_getInstance, [send(this, jm_getPageContext, []), send(this, jm_getWeblisketSession, [])])]))]).

    
jmethod('JcHttpComponentView', i, jm_getTypeId, [],
    [nop,
        ret(fld(this, f_NO_TYPE))]).

    
jmethod('JcHttpComponentView', i, jm_getTransformDocumentInterface, [],
    [nop,
        ret(fld(this, f_transformDocumentInterface))]).

    
jmethod('JcHttpComponentView', i, jm_setTransformDocumentInterface, [l_transformDocumentInterface],
    [nop,
        set(fld(this, f_transformDocumentInterface), l_transformDocumentInterface)]).

    
jmethod('JcHttpComponentView', i, jm_addDomNodeInterface, [l_domNodeInterface],
    [nop,
        do(send(fld(this, f_domNodeInterfaceVector), jm_add, [l_domNodeInterface]))]).

    
jmethod('JcHttpComponentView', i, jm_toXmlDoc, [],
    [nop,
        try([
            local(l_size, send(fld(this, f_domNodeInterfaceVector), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_domNodeInterface, send(fld(this, f_domNodeInterfaceVector), jm_get, [l_index])),
                do(send(send(fld(this, f_transformDocumentInterface), jm_getBaseNode, []), jm_appendChild, [send(l_domNodeInterface, jm_toXmlNode, [send(fld(this, f_transformDocumentInterface), jm_getDoc, [])])]))]),
            ret(send(send(this, jm_getTransformDocumentInterface, []), jm_getDoc, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_HttpComponentView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlDoc()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcHttpComponentView', i, jm_getDoc, [],
    [nop,
        local(l_document, send(send(this, jm_getTransformInfoInterface, []), jm_getDataDocument, [])),
        local(l_node, scall('JcDomNodeHelper', jm_getFirstChildElement, [l_document])),
        if(ne(l_node, null), [
            local(l_dataNode, send(send(send(this, jm_getTransformDocumentInterface, []), jm_getDoc, []), jm_importNode, [l_node, true])),
            if(ne(l_dataNode, null), [
                do(send(send(send(this, jm_getTransformDocumentInterface, []), jm_getBaseNode, []), jm_appendChild, [l_dataNode]))], [])], []),
        ret(send(send(this, jm_getTransformDocumentInterface, []), jm_getDoc, []))]).

    
jmethod('JcHttpComponentView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_toXmlDoc, [])),
            local(l_success, scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_getDoc, [])])),
            local(l_result, send(new('JcBasicTransformer', [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, [])]), jm_translate, [l_success])),
            ret(l_result)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_HttpComponentView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcHttpComponentView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcTransformInfoHttpComposite', jm_getTransformInfoInterface, []))]).

