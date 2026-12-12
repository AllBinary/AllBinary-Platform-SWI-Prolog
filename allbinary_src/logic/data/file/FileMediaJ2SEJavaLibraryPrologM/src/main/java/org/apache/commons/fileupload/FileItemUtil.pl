% Generated Code Do Not Modify

jclass('JcFileItemUtil', 'JObject', [], [f_logUtil = null, f_DEFAULT_CHARSET = null], ['instance' = null], 'org.apache.commons.fileupload', class).

jmethod('JcFileItemUtil', s, jclinit, [],
    [nop,
        set(sf('JcFileItemUtil', 'instance'), new('JcFileItemUtil', []))]).

jmethod('JcFileItemUtil', s, jnew, [],
    [ret(alloc('JcFileItemUtil', jinit_JcFileItemUtil, [], false))]).

jmethod('JcFileItemUtil', i, jinit_JcFileItemUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_DEFAULT_CHARSET), "ISO-8859-1")]).

    
jmethod('JcFileItemUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileItemUtil', 'instance'))]).

    
jmethod('JcFileItemUtil', i, jm_getString, [l_byteArray],
    [ret(overload(this, [jm_getString__1, jm_getString__2], [['['], ['L:JcFileItemStream']], [l_byteArray]))]).

jmethod('JcFileItemUtil', i, jm_getString__1, [l_byteArray],
    [nop,
        ret(rt(newString, [l_byteArray, fld(this, f_DEFAULT_CHARSET)]))]).

    
jmethod('JcFileItemUtil', i, jm_getString__2, [l_fileItem],
    [nop,
        ret(rt(newString, [send(this, jm_getBytes, [l_fileItem]), fld(this, f_DEFAULT_CHARSET)]))]).

    
jmethod('JcFileItemUtil', i, jm_getBytes, [l_fileItem],
    [nop,
        local(l_streamUtil, scall('JcStreamUtil', jm_getInstance, [])),
        local(l_inputStream, null),
        local(l_outputStream, null),
        try([
            set(l_inputStream, send(l_fileItem, jm_openStream, [])),
            set(l_outputStream, new('JcByteArrayOutputStream', [])),
            if(send(l_fileItem, jm_isFormField, []), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("FileItemStream FieldName: "), str(send(l_fileItem, jm_getFieldName, []))), this, "write()"]))], [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Uploaded File FieldName: "])),
                do(send(l_stringBuffer, jm_append, [send(l_fileItem, jm_getFieldName, [])])),
                do(send(l_stringBuffer, jm_append, [" name = "])),
                do(send(l_stringBuffer, jm_append, [send(l_fileItem, jm_getName, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "write()"]))]),
            set(l_outputStream, send(l_streamUtil, jm_get, [l_inputStream, l_outputStream, newarr([16384], 0)])),
            ret(send(l_outputStream, jm_toByteArray, []))], [], [
            do(send(l_streamUtil, jm_close, [l_outputStream])),
            do(send(l_streamUtil, jm_close, [l_inputStream]))])]).

    
jmethod('JcFileItemUtil', i, jm_write, [l_fileItem, l_file],
    [nop,
        do(send(l_fileItem, jm_write, [scall('JcAbFileNativeUtil', jm_get, [l_file])]))]).

