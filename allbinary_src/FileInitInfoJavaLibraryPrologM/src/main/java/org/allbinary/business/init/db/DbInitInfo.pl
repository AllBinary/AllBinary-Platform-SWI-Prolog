% Generated Code Do Not Modify

jclass('JcDbInitInfo', 'JcDbConnectionInfo', [], [f_commonStrings = null, f_directory = null, f_httpData = null, f_GET_URL = null, f_PACKAGE = null, f_initFileName = null, f_hasRead = false], [], 'org.allbinary.business.init.db', class).

jmethod('JcDbInitInfo', s, jclinit, [],
    [nop,
        do(scall('JcDbConnectionInfo', jclinit, []))]).

    
jmethod('JcDbInitInfo', s, jnew, [l_initFileName, l_read],
    [ret(alloc('JcDbInitInfo', jinit_JcDbInitInfo, [l_initFileName, l_read], false))]).

jmethod('JcDbInitInfo', i, jinit_JcDbInitInfo, [l_initFileName, l_read],
    [nop,
        do(nv(this, 'JcDbConnectionInfo', jinit_JcDbConnectionInfo, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, [])),
        set(fld(this, f_httpData), scall('JcHttpData', jm_getInstance, [])),
        set(fld(this, f_GET_URL), "getUrl"),
        set(fld(this, f_PACKAGE), fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_DBINITPATH)),
        set(fld(this, f_hasRead), false),
        set(fld(this, f_initFileName), l_initFileName),
        if(l_read, [
            do(send(this, jm_updateIfNeeded, []))], [
            do(send(this, jm_setHasRead, [true]))])]).

    
jmethod('JcDbInitInfo', i, jm_getUrl, [],
    [nop,
        local(l_url, sup(this, 'JcDbConnectionInfo', jm_getUrl, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
            do(scall('JcPreLogUtil', jm_put, [cat(str(fld(fld(this, f_httpData), f_URL_LABEL)), str(l_url)), this, fld(this, f_GET_URL)]))], []),
        ret(l_url)]).

    
jmethod('JcDbInitInfo', i, jm_write, [],
    [nop,
        local(l_PATH, new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(fld(this, f_PACKAGE))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(fld(this, f_directory), jm_create, [l_PATH])),
        local(l_FILEABPATH, new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(fld(this, f_PACKAGE))), fld(this, f_initFileName)])),
        try([
            local(l_newFile, scall('JcAbFile', jm_createAbFileFromAbPath, [l_FILEABPATH])),
            do(send(l_newFile, jm_createNewFile, [])),
            local(l_dataOutputStream, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_newFile])),
            try([
                local(l_cryptedJdbcDriver, send(send(new('JcWeakCrypt', [1]), jm_encrypt, [send(this, jm_getJdbcDriver, [])]), jm_getBytes, [])),
                local(l_cryptedName, send(send(new('JcWeakCrypt', [2]), jm_encrypt, [send(this, jm_getName, [])]), jm_getBytes, [])),
                local(l_cryptedUserName, send(send(new('JcWeakCrypt', [3]), jm_encrypt, [send(this, jm_getUserName, [])]), jm_getBytes, [])),
                local(l_cryptedPassword, send(send(new('JcWeakCrypt', [4]), jm_encrypt, [send(this, jm_getPassword, [])]), jm_getBytes, [])),
                local(l_cryptedSchema, send(send(new('JcWeakCrypt', [5]), jm_encrypt, [send(this, jm_getSchema, [])]), jm_getBytes, [])),
                local(l_cryptedServer, send(send(new('JcWeakCrypt', [6]), jm_encrypt, [send(this, jm_getServer, [])]), jm_getBytes, [])),
                local(l_cryptedPort, send(send(new('JcWeakCrypt', [7]), jm_encrypt, [send(this, jm_getPort, [])]), jm_getBytes, [])),
                do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_cryptedJdbcDriver])])),
                do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_cryptedName])])),
                do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_cryptedUserName])])),
                do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_cryptedPassword])])),
                do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_cryptedSchema])])),
                do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_cryptedServer])])),
                do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_cryptedPort])])),
                set(fld(this, f_hasRead), false)], [], [
                do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_dataOutputStream]))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [cat(str("Failed Write: "), str(send(l_FILEABPATH, jm_toString, []))), this, "write", l_e]))], [])])], none)]).

    
jmethod('JcDbInitInfo', i, jm_load, [],
    [nop,
        local(l_FILEABPATH, new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(fld(this, f_PACKAGE))), fld(this, f_initFileName)])),
        try([
            local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_FILEABPATH])),
            if(send(l_file, jm_isFile, []), [
                local(l_iFile, scall('JcAbFileInputStream', jm_createFromAbFile, [l_file])),
                local(l_iData, new('JcAbDataInputStream', [l_iFile])),
                try([
                    local(l_decryptedJdbcDriver, rt(newString, [scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])])),
                    local(l_decryptedName, rt(newString, [scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])])),
                    local(l_decryptedUserName, rt(newString, [scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])])),
                    local(l_decryptedPassword, rt(newString, [scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])])),
                    local(l_decryptedSchema, rt(newString, [scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])])),
                    local(l_decryptedServer, rt(newString, [scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])])),
                    local(l_decryptedPort, rt(newString, [scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])])),
                    do(send(this, jm_setJdbcDriver, [send(new('JcWeakCrypt', [1]), jm_decrypt, [l_decryptedJdbcDriver])])),
                    do(send(this, jm_setName, [send(new('JcWeakCrypt', [2]), jm_decrypt, [l_decryptedName])])),
                    do(send(this, jm_setUserName, [send(new('JcWeakCrypt', [3]), jm_decrypt, [l_decryptedUserName])])),
                    do(send(this, jm_setPassword, [send(new('JcWeakCrypt', [4]), jm_decrypt, [l_decryptedPassword])])),
                    do(send(this, jm_setSchema, [send(new('JcWeakCrypt', [5]), jm_decrypt, [l_decryptedSchema])])),
                    do(send(this, jm_setServer, [send(new('JcWeakCrypt', [6]), jm_decrypt, [l_decryptedServer])])),
                    do(send(this, jm_setPort, [send(new('JcWeakCrypt', [7]), jm_decrypt, [l_decryptedPort])])),
                    local(l_stringUtil, scall('JcStringUtil', jm_getInstance, []))], [], [
                    do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_iData]))])], [
                set(fld(this, f_hasRead), false),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
                    do(scall('JcPreLogUtil', jm_put, [cat(str("Not a File - Failed Loading: "), str(send(l_FILEABPATH, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_LOAD)]))], [])])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [cat(str("Failed Loading: "), str(send(l_FILEABPATH, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_LOAD), l_e]))], [])])], none)]).

    
jmethod('JcDbInitInfo', i, jm_setHasRead, [l_value],
    [nop,
        set(fld(this, f_hasRead), l_value)]).

    
jmethod('JcDbInitInfo', i, jm_updateIfNeeded, [],
    [nop,
        try([
            if(not(fld(this, f_hasRead)), [
                set(fld(this, f_hasRead), true),
                do(send(this, jm_load, []))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "updateIfNeeded", l_e]))], [])])], none)]).

    
jmethod('JcDbInitInfo', i, jm_getName, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
            do(scall('JcPreLogUtil', jm_put, [cat(str("Name: "), str(sup(this, 'JcDbConnectionInfo', jm_getName, []))), this, "getName"]))], []),
        ret(sup(this, 'JcDbConnectionInfo', jm_getName, []))]).

    
jmethod('JcDbInitInfo', i, jm_getUserName, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
            do(scall('JcPreLogUtil', jm_put, [cat(str("Name: "), str(sup(this, 'JcDbConnectionInfo', jm_getUserName, []))), this, "getUserName"]))], []),
        ret(sup(this, 'JcDbConnectionInfo', jm_getUserName, []))]).

    
jmethod('JcDbInitInfo', i, jm_getPassword, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        ret(sup(this, 'JcDbConnectionInfo', jm_getPassword, []))]).

    
jmethod('JcDbInitInfo', i, jm_getSchema, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        ret(sup(this, 'JcDbConnectionInfo', jm_getSchema, []))]).

    
jmethod('JcDbInitInfo', i, jm_getServer, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        ret(sup(this, 'JcDbConnectionInfo', jm_getServer, []))]).

    
jmethod('JcDbInitInfo', i, jm_getPort, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        ret(sup(this, 'JcDbConnectionInfo', jm_getPort, []))]).

