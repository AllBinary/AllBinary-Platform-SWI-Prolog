% Generated Code Do Not Modify

jclass('JcAbFileItem', 'JObject', ['JcFileItem'], [f_logUtil = null, f_commonStrings = null, f_name = null, f_fieldName = null, f_byteArray = null], [], 'org.allbinary.logic.communication.http.file.upload', class).

jmethod('JcAbFileItem', s, jclinit, [],
    [nop]).

    
jmethod('JcAbFileItem', s, jnew, [l_name, l_fieldName, l_byteArray],
    [ret(alloc('JcAbFileItem', jinit_JcAbFileItem, [l_name, l_fieldName, l_byteArray], false))]).

jmethod('JcAbFileItem', i, jinit_JcAbFileItem, [l_name, l_fieldName, l_byteArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_fieldName), l_fieldName),
        set(fld(this, f_byteArray), l_byteArray)]).

    
jmethod('JcAbFileItem', i, jm_getInputStream, [],
    [nop,
        throw(new('JcIOException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAbFileItem', i, jm_getContentType, [],
    [nop,
        ret(null)]).

    
jmethod('JcAbFileItem', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcAbFileItem', i, jm_isInMemory, [],
    [nop,
        ret(true)]).

    
jmethod('JcAbFileItem', i, jm_getSize, [],
    [nop,
        ret(conv(l, alen(fld(this, f_byteArray))))]).

    
jmethod('JcAbFileItem', i, jm_get, [],
    [nop,
        ret(fld(this, f_byteArray))]).

    
jmethod('JcAbFileItem', i, jm_getString, [l_encoding],
    [nop,
        ret(rt(newString, [fld(this, f_byteArray), l_encoding]))]).

    
jmethod('JcAbFileItem', i, jm_getString, [],
    [nop,
        try([
            ret(send(scall('JcFileItemUtil', jm_getInstance, []), jm_getString, [fld(this, f_byteArray)]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getString", l_e]))], []),
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])], none)]).

    
jmethod('JcAbFileItem', i, jm_write, [l_file],
    [ret(overload(this, [jm_write__1, jm_write__2], [['L:JcFile'], ['L:JcAbFile']], [l_file]))]).

jmethod('JcAbFileItem', i, jm_write__1, [l_file],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAbFileItem', i, jm_write__2, [l_file],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAbFileItem', i, jm_delete, [],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), "delete()"]))]).

    
jmethod('JcAbFileItem', i, jm_getFieldName, [],
    [nop,
        ret(fld(this, f_fieldName))]).

    
jmethod('JcAbFileItem', i, jm_setFieldName, [l_name],
    [nop,
        set(fld(this, f_fieldName), l_name)]).

    
jmethod('JcAbFileItem', i, jm_isFormField, [],
    [nop,
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_fieldName)]), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcAbFileItem', i, jm_setFormField, [l_state],
    [nop]).

    
jmethod('JcAbFileItem', i, jm_getOutputStream, [],
    [nop,
        throw(new('JcIOException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAbFileItem', i, jm_getHeaders, [],
    [nop,
        throw(new('JcRuntimeException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAbFileItem', i, jm_setHeaders, [l_fih],
    [nop,
        throw(new('JcRuntimeException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

