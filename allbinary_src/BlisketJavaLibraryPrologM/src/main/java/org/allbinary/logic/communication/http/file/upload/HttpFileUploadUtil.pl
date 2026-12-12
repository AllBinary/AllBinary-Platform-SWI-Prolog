% Generated Code Do Not Modify

jclass('JcHttpFileUploadUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.communication.http.file.upload', class).

jmethod('JcHttpFileUploadUtil', s, jclinit, [],
    [nop,
        set(sf('JcHttpFileUploadUtil', 'instance'), new('JcHttpFileUploadUtil', []))]).

    
jmethod('JcHttpFileUploadUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHttpFileUploadUtil', 'instance'))]).

    
jmethod('JcHttpFileUploadUtil', s, jnew, [],
    [ret(alloc('JcHttpFileUploadUtil', jinit_JcHttpFileUploadUtil, [], false))]).

jmethod('JcHttpFileUploadUtil', i, jinit_JcHttpFileUploadUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcHttpFileUploadUtil', i, jm_isValid, [l_anyType],
    [nop,
        if(and(ne(l_anyType, null), not(isstr(l_anyType))), [
            if(inst(l_anyType, 'JcFileItem'), [
                ret(true)], [
                throw(new('JcException', [cat(str("Object Not Instance Of FileItem but is: "), str(scall('JcClassUtil', jm_viewAll, [l_anyType, fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])))]))])], []),
        ret(false)]).

    
jmethod('JcHttpFileUploadUtil', s, jm_log, [l_fileItem],
    [ret(overload(static('JcHttpFileUploadUtil'), [jm_log__1, jm_log__2], [['L:JcFileItemStream'], ['L:JcFileItem']], [l_fileItem]))]).

jmethod('JcHttpFileUploadUtil', s, jm_log__1, [l_fileItem],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, ["FileItem Log:"])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["Content Type:"])),
        do(send(l_stringBuffer, jm_append, [send(l_fileItem, jm_getContentType, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["Field Name:"])),
        do(send(l_stringBuffer, jm_append, [send(l_fileItem, jm_getFieldName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["Name:"])),
        do(send(l_stringBuffer, jm_append, [send(l_fileItem, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["Size:"])),
        do(send(l_stringBuffer, jm_append, [" Not Calculated Yet"])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTP)]), [
            do(send(l_logUtil, jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcHttpFileUploadUtil', jm_getInstance, []), "log()"]))], [])]).

    
jmethod('JcHttpFileUploadUtil', s, jm_log__2, [l_fileItem],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, ["FileItem Log:"])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["Content Type:"])),
        do(send(l_stringBuffer, jm_append, [send(l_fileItem, jm_getContentType, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["Field Name:"])),
        do(send(l_stringBuffer, jm_append, [send(l_fileItem, jm_getFieldName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["Name:"])),
        do(send(l_stringBuffer, jm_append, [send(l_fileItem, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["Size:"])),
        do(send(l_stringBuffer, jm_appendlong, [conv(l, send(l_fileItem, jm_getSize, []))])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(l_logUtil, jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcHttpFileUploadUtil', jm_getInstance, []), "log()"]))], [])]).

