% Generated Code Do Not Modify

jclass('JcTransformHttpRequestDocument', 'JObject', ['JcTransformDocumentInterface'], [f_logUtil = null, f_commonStrings = null, f_baseNode = null, f_document = null], ['language' = null, 'local' = null], 'org.allbinary.logic.visual.transform.data', class).

jmethod('JcTransformHttpRequestDocument', s, jclinit, [],
    [nop,
        set(sf('JcTransformHttpRequestDocument', 'language'), "en"),
        set(sf('JcTransformHttpRequestDocument', 'local'), "US")]).

    
jmethod('JcTransformHttpRequestDocument', s, jnew, [l_pageContext, l_weblisketSession],
    [ret(alloc('JcTransformHttpRequestDocument', jinit_JcTransformHttpRequestDocument, [l_pageContext, l_weblisketSession], false))]).

jmethod('JcTransformHttpRequestDocument', i, jinit_JcTransformHttpRequestDocument, [l_pageContext, l_weblisketSession],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_contentType, send(scall('JcAcceptableResponseGenerator', jm_getInstance, []), jm_get, [send(l_pageContext, jm_getRequest, [])])),
            set(fld(this, f_document), scall('JcDomDocumentHelper', jm_create, [])),
            local(l_contentTypeNode, send(fld(this, f_document), jm_createElement, [l_contentType])),
            local(l_languageTypeNode, send(fld(this, f_document), jm_createElement, [sf('JcTransformHttpRequestDocument', 'language')])),
            local(l_localTypeNode, send(fld(this, f_document), jm_createElement, [sf('JcTransformHttpRequestDocument', 'local')])),
            set(fld(this, f_baseNode), l_localTypeNode),
            do(send(l_languageTypeNode, jm_appendChild, [l_localTypeNode])),
            do(send(l_contentTypeNode, jm_appendChild, [l_languageTypeNode])),
            do(send(fld(this, f_document), jm_appendChild, [l_contentTypeNode])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(this, jm_log, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformHttpRequestDocument', s, jnew, [l_searchRequest],
    [ret(alloc('JcTransformHttpRequestDocument', jinit_JcTransformHttpRequestDocument, [l_searchRequest], false))]).

jmethod('JcTransformHttpRequestDocument', i, jinit_JcTransformHttpRequestDocument, [l_searchRequest],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_contentType, send(l_searchRequest, jm_getContentType, [])),
            set(fld(this, f_document), scall('JcDomDocumentHelper', jm_create, [])),
            local(l_contentTypeNode, send(fld(this, f_document), jm_createElement, [l_contentType])),
            local(l_languageTypeNode, send(fld(this, f_document), jm_createElement, [sf('JcTransformHttpRequestDocument', 'language')])),
            local(l_localTypeNode, send(fld(this, f_document), jm_createElement, [sf('JcTransformHttpRequestDocument', 'local')])),
            set(fld(this, f_baseNode), l_localTypeNode),
            do(send(l_languageTypeNode, jm_appendChild, [l_localTypeNode])),
            do(send(l_contentTypeNode, jm_appendChild, [l_languageTypeNode])),
            do(send(fld(this, f_document), jm_appendChild, [l_contentTypeNode]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformHttpRequestDocument', i, jm_getBaseNode, [],
    [nop,
        ret(fld(this, f_baseNode))]).

    
jmethod('JcTransformHttpRequestDocument', i, jm_getDoc, [],
    [nop,
        ret(fld(this, f_document))]).

    
jmethod('JcTransformHttpRequestDocument', i, jm_log, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(ne(fld(this, f_baseNode), null), [
            do(send(l_stringBuffer, jm_append, ["BaseNode: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_baseNode), jm_getNodeName, [])]))], [
            do(send(l_stringBuffer, jm_append, ["Log-Error: BaseNode is Null"]))]),
        do(send(l_stringBuffer, jm_append, [jesc("\\nDocument: ")])),
        do(send(l_stringBuffer, jm_append, [scall('JcXmlDocumentHelper', jm_toString, [fld(this, f_document)])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

