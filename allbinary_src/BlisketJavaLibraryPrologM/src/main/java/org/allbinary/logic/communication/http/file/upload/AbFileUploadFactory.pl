% Generated Code Do Not Modify

jclass('JcAbFileUploadFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.communication.http.file.upload', class).

jmethod('JcAbFileUploadFactory', s, jclinit, [],
    [nop,
        set(sf('JcAbFileUploadFactory', 'instance'), new('JcAbFileUploadFactory', []))]).

    
jmethod('JcAbFileUploadFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbFileUploadFactory', 'instance'))]).

    
jmethod('JcAbFileUploadFactory', s, jnew, [],
    [ret(alloc('JcAbFileUploadFactory', jinit_JcAbFileUploadFactory, [], false))]).

jmethod('JcAbFileUploadFactory', i, jinit_JcAbFileUploadFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcAbFileUploadFactory', i, jm_getFileItemStreamList, [l_httpServletRequest],
    [nop,
        try([
            local(l_fileUpload, new('JcAbFileUpload', [new('JcAbFileItemFactory', [])])),
            local(l_iterator, send(l_fileUpload, jm_getItemIterator, [l_httpServletRequest])),
            local(l_items, new('JcArrayList', [])),
            while(send(l_iterator, jm_hasNext, []), [
                local(l_fileItemStream, send(l_iterator, jm_next, [])),
                do(scall('JcHttpFileUploadUtil', jm_log, [l_fileItemStream])),
                local(l_fileItem, new('JcAbFileItem', [send(l_fileItemStream, jm_getName, []), send(l_fileItemStream, jm_getFieldName, []), send(scall('JcFileItemUtil', jm_getInstance, []), jm_getBytes, [l_fileItemStream])])),
                do(send(l_items, jm_add, [l_fileItem]))]),
            ret(l_items)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "get()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcAbFileUploadFactory', i, jm_getFileItemList, [l_httpServletRequest],
    [nop,
        try([
            local(l_abFileUpload, new('JcAbFileUpload', [new('JcAbFileItemFactory', [])])),
            ret(send(l_abFileUpload, jm_parseRequest, [l_httpServletRequest]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "get()", l_e]))], []),
            throw(l_e)])], none)]).

