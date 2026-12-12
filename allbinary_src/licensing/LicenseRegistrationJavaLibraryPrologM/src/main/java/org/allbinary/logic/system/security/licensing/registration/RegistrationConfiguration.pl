% Generated Code Do Not Modify

jclass('JcRegistrationConfiguration', 'JObject', [], [f_logUtil = null, f_registrationCode = null, f_NAME = null, f_FILE = null], ['SINGLETON' = null], 'org.allbinary.logic.system.security.licensing.registration', class).

jmethod('JcRegistrationConfiguration', s, jclinit, [],
    [nop,
        set(sf('JcRegistrationConfiguration', 'SINGLETON'), new('JcRegistrationConfiguration', []))]).

    
jmethod('JcRegistrationConfiguration', s, jnew, [],
    [ret(alloc('JcRegistrationConfiguration', jinit_JcRegistrationConfiguration, [], false))]).

jmethod('JcRegistrationConfiguration', i, jinit_JcRegistrationConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_registrationCode), "No Registration Code"),
        set(fld(this, f_NAME), "registrationid"),
        set(fld(this, f_FILE), "Registration.dat"),
        try([
            if(send(scall('JcFileFactory', jm_getInstance, []), jm_isFile, [fld(this, f_FILE)]), [
                do(send(this, jm_read, []))], [
                do(send(this, jm_write, []))])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcRegistrationConfiguration', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRegistrationConfiguration', 'SINGLETON'))]).

    
jmethod('JcRegistrationConfiguration', i, jm_read, [],
    [nop,
        local(l_fileInputStreamFactory, scall('JcFileStreamFactory', jm_getInstance, [])),
        local(l_fileInputStream, send(l_fileInputStreamFactory, jm_getFileInputStreamInstance, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(this, f_FILE)])),
        local(l_dataInputStream, new('JcDataInputStream', [l_fileInputStream])),
        do(send(this, jm_setRegistrationCode, [send(l_dataInputStream, jm_readUTF, [])])),
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, ["Read Configuration: "]), jm_append, [send(this, jm_toString, [])]), jm_toString, []), this, "read"]))]).

    
jmethod('JcRegistrationConfiguration', i, jm_write, [],
    [nop,
        local(l_dataOutputStream, null),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Write Configuration: "]), jm_append, [send(this, jm_toString, [])]), jm_toString, []), this, "write"])),
            local(l_fileInputStreamFactory, scall('JcFileStreamFactory', jm_getInstance, [])),
            local(l_fileOutputStream, send(l_fileInputStreamFactory, jm_getFileOutputStreamInstance, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(this, f_FILE)])),
            set(l_dataOutputStream, new('JcAbDataOutputStream', [l_fileOutputStream])),
            do(send(l_dataOutputStream, jm_writeUTF, [send(this, jm_getRegistrationCode, [])])),
            do(send(l_dataOutputStream, jm_flush, []))], [], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_dataOutputStream]))])]).

    
jmethod('JcRegistrationConfiguration', i, jm_toString, [],
    [nop,
        ret(send(send(send(new('JcStringMaker', []), jm_append, ["Registration Code: "]), jm_append, [send(this, jm_getRegistrationCode, [])]), jm_toString, []))]).

    
jmethod('JcRegistrationConfiguration', i, jm_setRegistrationCode, [l_registrationCode],
    [nop,
        set(fld(this, f_registrationCode), l_registrationCode)]).

    
jmethod('JcRegistrationConfiguration', i, jm_getRegistrationCode, [],
    [nop,
        ret(fld(this, f_registrationCode))]).

