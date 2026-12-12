% Generated Code Do Not Modify

jclass('JcTransformTag', 'JcTransformInfoTag', [], [f_logUtil_TransformTag = null], [], 'tags', class).

jmethod('JcTransformTag', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoTag', jclinit, []))]).

    
jmethod('JcTransformTag', s, jnew, [],
    [ret(alloc('JcTransformTag', jinit_JcTransformTag, [], false))]).

jmethod('JcTransformTag', i, jinit_JcTransformTag, [],
    [nop,
        do(nv(this, 'JcTransformInfoTag', jinit_JcTransformInfoTag, [new('JcViewHelperFactory', [])])),
        set(fld(this, f_logUtil_TransformTag), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_TransformTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcTransformTag', s, jnew, [l_tagHelperFactoryInterface],
    [ret(alloc('JcTransformTag', jinit_JcTransformTag, [l_tagHelperFactoryInterface], false))]).

jmethod('JcTransformTag', i, jinit_JcTransformTag, [l_tagHelperFactoryInterface],
    [nop,
        do(nv(this, 'JcTransformInfoTag', jinit_JcTransformInfoTag, [l_tagHelperFactoryInterface])),
        set(fld(this, f_logUtil_TransformTag), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_TransformTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcTransformTag', i, jm_view, [],
    [nop,
        try([
            local(l_result, send(send(send(send(this, jm_getHelper, []), jm_getClass, []), jm_getMethod, ["view", null]), jm_invoke, [send(this, jm_getHelper, []), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil_TransformTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil_TransformTag), jm_putF, [cat(str(jesc("Creating with: \\n")), str(send(send(this, jm_getPropertiesHashMap, []), jm_toString, []))), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["ViewTag Start For: "])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
                do(send(l_stringBuffer, jm_append, [jesc("\\nViewFile: ")])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getObjectFile, [])])),
                do(send(fld(this, f_logUtil_TransformTag), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            do(send(this, jm_setHelper, [])),
            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(this, jm_view, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil_TransformTag), jm_putF, ["Tag End", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            ret(sf('JcTransformInfoTag', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTransformInfoTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTransformInfoTag', 'SKIP_BODY'))])], none)]).

