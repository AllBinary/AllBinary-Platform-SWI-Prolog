% Generated Code Do Not Modify

jclass('JcInstallerInfo', 'JObject', [], [f_logUtil = null], ['instance' = null, 'INITFILENAME' = null, 'PACKAGE' = null, 'userName' = null, 'password' = null, 'hasRead' = false], 'org.allbinary.business.init', class).

jmethod('JcInstallerInfo', s, jclinit, [],
    [nop,
        set(sf('JcInstallerInfo', 'instance'), new('JcInstallerInfo', [])),
        set(sf('JcInstallerInfo', 'INITFILENAME'), "installerdata.dat"),
        set(sf('JcInstallerInfo', 'PACKAGE'), fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)),
        set(sf('JcInstallerInfo', 'userName'), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(sf('JcInstallerInfo', 'password'), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(sf('JcInstallerInfo', 'hasRead'), false)]).

    
jmethod('JcInstallerInfo', s, jnew, [],
    [ret(alloc('JcInstallerInfo', jinit_JcInstallerInfo, [], false))]).

jmethod('JcInstallerInfo', i, jinit_JcInstallerInfo, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcInstallerInfo', i, jm_write, [],
    [nop,
        local(l_FILEABPATH, new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(sf('JcInstallerInfo', 'PACKAGE'))), sf('JcInstallerInfo', 'INITFILENAME')])),
        try([
            local(l_newFile, scall('JcAbFile', jm_createAbFileFromAbPath, [l_FILEABPATH])),
            do(send(l_newFile, jm_createNewFile, [])),
            local(l_dataOutputStream, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_newFile])),
            local(l_cryptedUserName, send(send(new('JcWeakCrypt', [1]), jm_encrypt, [send(this, jm_getUserName, [])]), jm_getBytes, [])),
            local(l_cryptedPassword, send(send(new('JcWeakCrypt', [2]), jm_encrypt, [send(this, jm_getPassword, [])]), jm_getBytes, [])),
            do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_cryptedUserName])])),
            do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_cryptedPassword])])),
            set(sf('JcInstallerInfo', 'hasRead'), false)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Failed", this, "write"]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcInstallerInfo', i, jm_read, [],
    [nop,
        local(l_FILEABPATH, new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(sf('JcInstallerInfo', 'PACKAGE'))), sf('JcInstallerInfo', 'INITFILENAME')])),
        try([
            local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_FILEABPATH])),
            if(send(l_file, jm_isFile, []), [
                local(l_iFile, new('JcAbFileLocalInputStream', [l_file])),
                local(l_iData, new('JcAbDataInputStream', [l_iFile])),
                local(l_decryptedUserName, rt(newString, [scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])])),
                local(l_decryptedPassword, rt(newString, [scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])])),
                do(send(this, jm_setUserName, [send(new('JcWeakCrypt', [1]), jm_decrypt, [l_decryptedUserName])])),
                do(send(this, jm_setPassword, [send(new('JcWeakCrypt', [2]), jm_decrypt, [l_decryptedPassword])]))], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Not a File - Failed Loading: "), str(send(l_FILEABPATH, jm_toString, []))), this, "read"]))], [])])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Failed", this, "read"]))], [])])], none)]).

    
jmethod('JcInstallerInfo', s, jm_setHasRead, [l_value],
    [nop,
        set(sf('JcInstallerInfo', 'hasRead'), l_value)]).

    
jmethod('JcInstallerInfo', i, jm_setUserName, [l_userName],
    [nop,
        set(sf('JcInstallerInfo', 'userName'), l_userName)]).

    
jmethod('JcInstallerInfo', i, jm_setPassword, [l_password],
    [nop,
        set(sf('JcInstallerInfo', 'password'), l_password)]).

    
jmethod('JcInstallerInfo', i, jm_updateIfNeeded, [],
    [nop,
        if(not(sf('JcInstallerInfo', 'hasRead')), [
            set(sf('JcInstallerInfo', 'hasRead'), true),
            do(send(this, jm_read, [])),
            if(or(eq(sf('JcInstallerInfo', 'userName'), null), eq(sf('JcInstallerInfo', 'password'), null)), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Failed", this, "updateIfNeeded"]))], [])], [])], [])]).

    
jmethod('JcInstallerInfo', i, jm_getUserName, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        ret(sf('JcInstallerInfo', 'userName'))]).

    
jmethod('JcInstallerInfo', i, jm_getPassword, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        ret(sf('JcInstallerInfo', 'password'))]).

    
jmethod('JcInstallerInfo', i, jm_isValid, [l_userName, l_password],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        if(and(and(and(ne(sf('JcInstallerInfo', 'userName'), null), eq(send(sf('JcInstallerInfo', 'userName'), jm_compareTo, [l_userName]), 0)), ne(sf('JcInstallerInfo', 'password'), null)), eq(send(sf('JcInstallerInfo', 'password'), jm_compareTo, [l_password]), 0)), [
            ret(true)], []),
        ret(false)]).

