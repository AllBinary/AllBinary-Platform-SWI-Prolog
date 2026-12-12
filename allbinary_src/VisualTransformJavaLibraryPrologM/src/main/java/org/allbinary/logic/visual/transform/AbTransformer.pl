% Generated Code Do Not Modify

jclass('JcAbTransformer', 'JObject', ['JcBasicTransformerInterface'], [f_logUtil = null, f_commonStrings = null, f_transformInfoInterface = null, f_inputStream = null, f_uriResolver = null], [], 'org.allbinary.logic.visual.transform', class).

jmethod('JcAbTransformer', s, jclinit, [],
    [nop]).

    
jmethod('JcAbTransformer', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAbTransformer', jinit_JcAbTransformer, [l_transformInfoInterface], false))]).

jmethod('JcAbTransformer', i, jinit_JcAbTransformer, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface)]).

    
jmethod('JcAbTransformer', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(fld(this, f_transformInfoInterface))]).

    
jmethod('JcAbTransformer', i, jm_setInputStream, [l_inputStream],
    [nop,
        set(fld(this, f_inputStream), l_inputStream)]).

    
jmethod('JcAbTransformer', i, jm_setURIResolver, [l_uriResolver],
    [nop,
        set(fld(this, f_uriResolver), l_uriResolver)]).

    
jmethod('JcAbTransformer', i, jm_getInputStream, [],
    [nop,
        ret(fld(this, f_inputStream))]).

    
jmethod('JcAbTransformer', i, jm_getURIResolver, [],
    [nop,
        ret(fld(this, f_uriResolver))]).

    
jmethod('JcAbTransformer', i, jm_getStreamSource, [],
    [nop,
        ret(new('JcStreamSource', [send(this, jm_getInputStream, [])]))]).

    
jmethod('JcAbTransformer', i, jm_translate, [l_xmlDocumentStr],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XMLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(jesc("xml: \\n")), str(l_xmlDocumentStr)), this, "translate(String xmlDocumentStr)"]))], []),
            if(eq(send(this, jm_getURIResolver, []), null), [
                throw(new('JcException', ["No URIResolver"]))], []),
            local(l_result, send(scall('JcXslHelper', jm_getInstance, []), jm_translate, [send(this, jm_getURIResolver, []), new('JcStreamSource', [send(this, jm_getInputStream, [])]), new('JcStreamSource', [new('JcStringBufferInputStream', [l_xmlDocumentStr])])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("translated xml: "), str(l_result)), this, "translate(String xmlDocumentStr)"]))], []),
            local(l_transformInfoObjectConfigGeneratorInterface, send(scall('JcTransformInfoObjectConfigGeneratorFactory', jm_getInstance, []), jm_getInstance, [send(this, jm_getTransformInfoInterface, [])])),
            ret(send(l_transformInfoObjectConfigGeneratorInterface, jm_process, [l_result]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [send(fld(this, f_transformInfoInterface), jm_log, []), this, "translate(document)", l_e]))], []),
            throw(l_e)])], none)]).

