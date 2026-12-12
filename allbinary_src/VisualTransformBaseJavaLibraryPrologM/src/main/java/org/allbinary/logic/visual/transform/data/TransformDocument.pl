% Generated Code Do Not Modify

jclass('JcTransformDocument', 'JObject', ['JcTransformDocumentInterface'], [f_logUtil = null, f_commonStrings = null, f_baseNode = null, f_document = null], [], 'org.allbinary.logic.visual.transform.data', class).

jmethod('JcTransformDocument', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformDocument', s, jnew, [],
    [ret(alloc('JcTransformDocument', jinit_JcTransformDocument, [], false))]).

jmethod('JcTransformDocument', i, jinit_JcTransformDocument, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        try([
            set(fld(this, f_document), scall('JcDomDocumentHelper', jm_create, [])),
            local(l_allbinaryNode, send(fld(this, f_document), jm_createElement, ["allbinary"])),
            set(fld(this, f_baseNode), l_allbinaryNode),
            do(send(fld(this, f_document), jm_appendChild, [fld(this, f_baseNode)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(this, jm_log, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformDocument', i, jm_getBaseNode, [],
    [nop,
        ret(fld(this, f_baseNode))]).

    
jmethod('JcTransformDocument', i, jm_getDoc, [],
    [nop,
        ret(fld(this, f_document))]).

    
jmethod('JcTransformDocument', i, jm_log, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(ne(fld(this, f_baseNode), null), [
            do(send(l_stringBuffer, jm_append, ["BaseNode: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_baseNode), jm_getNodeName, [])]))], [
            do(send(l_stringBuffer, jm_append, ["Log-Error: BaseNode is Null"]))]),
        do(send(l_stringBuffer, jm_append, [jesc("\\nDocument: ")])),
        do(send(l_stringBuffer, jm_append, [scall('JcXmlDocumentHelper', jm_toString, [fld(this, f_document)])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

