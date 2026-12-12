% Generated Code Do Not Modify

jclass('JcContextUriResolver', 'JObject', ['JcURIResolver'], [f_logUtil = null, f_uriResolverStrings = null, f_basicURIResolver = null], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcContextUriResolver', s, jclinit, [],
    [nop]).

    
jmethod('JcContextUriResolver', s, jnew, [l_basicURIResolver],
    [ret(alloc('JcContextUriResolver', jinit_JcContextUriResolver, [l_basicURIResolver], false))]).

jmethod('JcContextUriResolver', i, jinit_JcContextUriResolver, [l_basicURIResolver],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_uriResolverStrings), scall('JcURIResolverStrings', jm_getInstance, [])),
        set(fld(this, f_basicURIResolver), l_basicURIResolver)]).

    
jmethod('JcContextUriResolver', i, jm_resolve, [l_href, l_base],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_INSTALLPATH)])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
            do(send(l_stringBuffer, jm_append, [l_href])),
            local(l_fileAbPath, new('JcAbFilePath', [send(l_stringBuffer, jm_toString, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XMLLOGGING)]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_ATTEMPT)])),
                do(send(l_stringBuffer, jm_append, [l_href])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_BASE)])),
                do(send(l_stringBuffer, jm_append, [l_base])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_NEW_PATH)])),
                do(send(l_stringBuffer, jm_append, [send(l_fileAbPath, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_NOTE)])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_URL_GLOBAL)])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_REQUIRED_EXTENSION)])),
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_basicURIResolver), jm_getExtension, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_uriResolverStrings), f_RESOLVE)]))], []),
            ret(new('JcStreamSource', [send(new('JcCryptFileReader', [fld(scall('JcTransformInfoTemplateData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoTemplateData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_getInputStream, [l_fileAbPath])]))], [c(['JcTransformerException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            throw(new('JcTransformerException', [l_e]))])], none)]).

    
jmethod('JcContextUriResolver', i, jm_toString, [],
    [nop,
        try([
            ret(cat(str(cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_INSTALLPATH)))), str(fld(fld(this, f_uriResolverStrings), f_IMPORT_URL))))], [c(['JcException'], l_e, [
            ret("ContextUriResolver - Does not work without webapp path should be changed")])], none)]).

