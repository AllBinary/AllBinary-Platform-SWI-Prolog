% Generated Code Do Not Modify

jclass('JcBasicUriResolver', 'JObject', ['JcURIResolver'], [f_logUtil = null, f_uriResolverStrings = null, f_extension = null], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcBasicUriResolver', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicUriResolver', s, jnew, [l_extension],
    [ret(alloc('JcBasicUriResolver', jinit_JcBasicUriResolver, [l_extension], false))]).

jmethod('JcBasicUriResolver', i, jinit_JcBasicUriResolver, [l_extension],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_uriResolverStrings), scall('JcURIResolverStrings', jm_getInstance, [])),
        set(fld(this, f_extension), l_extension)]).

    
jmethod('JcBasicUriResolver', i, jm_getExtension, [],
    [nop,
        ret(fld(this, f_extension))]).

    
jmethod('JcBasicUriResolver', i, jm_resolve, [l_href, l_base],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
            do(send(l_stringBuffer, jm_append, [l_href])),
            local(l_abPath, new('JcAbFilePath', [send(l_stringBuffer, jm_toString, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XMLLOGGING)]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_ATTEMPT)])),
                do(send(l_stringBuffer, jm_append, [l_href])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_BASE)])),
                do(send(l_stringBuffer, jm_append, [l_base])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_NEW_PATH)])),
                do(send(l_stringBuffer, jm_append, [send(l_abPath, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_NOTE)])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_URL_GLOBAL)])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_REQUIRED_EXTENSION)])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_extension)])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_uriResolverStrings), f_RESOLVE)]))], []),
            ret(new('JcStreamSource', [send(new('JcCryptFileReader', [fld(scall('JcTransformInfoTemplateData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoTemplateData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_getInputStream, [l_abPath])]))], [c(['JcTransformerException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            throw(new('JcTransformerException', [l_e]))])], none)]).

    
jmethod('JcBasicUriResolver', i, jm_toString, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_uriResolverStrings), f_IMPORT_URL)])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            ret("BasicUriResolver - Does not work without webapp path should be changed")])], none)]).

