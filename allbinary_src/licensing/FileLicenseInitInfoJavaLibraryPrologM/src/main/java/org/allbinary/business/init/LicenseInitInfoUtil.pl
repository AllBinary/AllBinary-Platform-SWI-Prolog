% Generated Code Do Not Modify

jclass('JcLicenseInitInfoUtil', 'JObject', [], [f_logUtil = null, f_stringUtil = null, f_INITFILENAME = null, f_ABOUT = null, f_PRIVACY_POLICY = null, f_filePath = null], ['instance' = null], 'org.allbinary.business.init', class).

jmethod('JcLicenseInitInfoUtil', s, jclinit, [],
    [nop,
        set(sf('JcLicenseInitInfoUtil', 'instance'), new('JcLicenseInitInfoUtil', []))]).

jmethod('JcLicenseInitInfoUtil', s, jnew, [],
    [ret(alloc('JcLicenseInitInfoUtil', jinit_JcLicenseInitInfoUtil, [], false))]).

jmethod('JcLicenseInitInfoUtil', i, jinit_JcLicenseInitInfoUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_INITFILENAME), "licenseinitdata.dat"),
        set(fld(this, f_ABOUT), "about"),
        set(fld(this, f_PRIVACY_POLICY), "privacy_policy"),
        set(fld(this, f_filePath), fld(fld(this, f_stringUtil), f_EMPTY_STRING))]).

    
jmethod('JcLicenseInitInfoUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLicenseInitInfoUtil', 'instance'))]).

    
jmethod('JcLicenseInitInfoUtil', i, jm_setFilePath, [l_filePath],
    [nop,
        set(fld(this, f_filePath), l_filePath)]).

    
jmethod('JcLicenseInitInfoUtil', i, jm_write, [l_initData],
    [nop,
        if(eq(fld(this, f_filePath), fld(fld(this, f_stringUtil), f_EMPTY_STRING)), [
            set(fld(this, f_filePath), cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH))))], []),
        try([
            local(l_tsUtil, scall('JcTsUtil', jm_getInstance, [])),
            local(l_dataOutputStream, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_filePath), fld(this, f_INITFILENAME)])),
            local(l_licenseIdCrypted, send(l_tsUtil, jm_getByteArray, [send(new('JcWeakCrypt', [1]), jm_encrypt, [send(l_initData, jm_getLicenseId, [])])])),
            do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_licenseIdCrypted])])),
            local(l_numberOfLicenseServers, send(l_initData, jm_getNumberOfServers, [])),
            do(send(l_dataOutputStream, jm_writeInt, [l_numberOfLicenseServers])),
            local(l_licenseServerCrypted, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_numberOfLicenseServers), [do(pre(l_index, i, 1))], [
                set(l_licenseServerCrypted, send(l_tsUtil, jm_getByteArray, [send(new('JcWeakCrypt', [3]), jm_encrypt, [send(l_initData, jm_getServer, [l_index])])])),
                do(send(l_dataOutputStream, jm_writeUTF, [scall('JcDatabaseEncoder', jm_encode, [l_licenseServerCrypted])]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [cat(str("Command Failed: "), str(fld(this, f_INITFILENAME))), this, "write", l_e])),
            do(send(scall('JcFileStreamFactory', jm_getInstance, []), jm_delete, [fld(this, f_filePath), fld(this, f_INITFILENAME)])),
            throw(l_e)])], none)]).

    
jmethod('JcLicenseInitInfoUtil', i, jm_read, [],
    [nop,
        ret(send(this, jm_readAgain, [0]))]).

    
jmethod('JcLicenseInitInfoUtil', i, jm_readAgain, [l_initializeCounter],
    [nop,
        local(l_METHOD_NAME, "readAgain"),
        if(eq(fld(this, f_filePath), fld(fld(this, f_stringUtil), f_EMPTY_STRING)), [
            set(fld(this, f_filePath), cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH))))], []),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("LicenseInitInfo File: "), str(fld(this, f_INITFILENAME))), this, l_METHOD_NAME])),
            local(l_fileStreamFactory, scall('JcFileStreamFactory', jm_getInstance, [])),
            local(l_iFile, send(l_fileStreamFactory, jm_getFileInputStreamInstance, [fld(this, f_filePath), fld(this, f_INITFILENAME)])),
            if(ne(l_iFile, null), [
                local(l_iData, new('JcAbDataInputStream', [l_iFile])),
                local(l_initInfo, new('JcLicenseInitInfo', [])),
                local(l_decodedByteArray, scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])),
                local(l_licenseIdDecoded, rt(newString, [l_decodedByteArray])),
                do(send(l_initInfo, jm_setLicenseId, [send(new('JcWeakCrypt', [1]), jm_decrypt, [l_licenseIdDecoded])])),
                local(l_numberOfLicenseServers, send(l_iData, jm_readInt, [])),
                local(l_NEXT_FILE, send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_NEXT)]), jm_append, [" License Server From File: "]), jm_toString, [])),
                local(l_licenseServerDecoded, null),
                for([local(l_index, 0)], cmp(lt, l_index, l_numberOfLicenseServers), [do(pre(l_index, i, 1))], [
                    set(l_decodedByteArray, scall('JcDatabaseEncoder', jm_decode, [send(l_iData, jm_readUTF, [])])),
                    set(l_licenseServerDecoded, rt(newString, [l_decodedByteArray])),
                    do(send(l_initInfo, jm_setServer, [send(new('JcWeakCrypt', [3]), jm_decrypt, [l_licenseServerDecoded]), l_index])),
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str(l_NEXT_FILE), str(send(l_initInfo, jm_getServer, [l_index]))), this, l_METHOD_NAME]))]),
                ret(l_initInfo)], [
                throw(new('JcException', [cat(str("Could Not Load License InitInfo: "), str(fld(this, f_INITFILENAME)))]))])], [c(['JcException'], l_e, [
            try([
                do(send(fld(this, f_logUtil), jm_put, [cat(str("Command Failed: "), str(fld(this, f_INITFILENAME))), this, l_METHOD_NAME, l_e]))], [c(['JcException'], l_e2, [
                do(send(fld(this, f_logUtil), jm_put, [cat(str("LicenseInitInfo Read Retry: "), str(fld(this, f_INITFILENAME))), this, "readAgain()", l_e2]))])], none),
            throw(new('JcException', [cat(str("LicenseInitInfo Read Error: "), str(fld(this, f_INITFILENAME)))]))])], none)]).

    
jmethod('JcLicenseInitInfoUtil', i, jm_getFilePath, [],
    [nop,
        ret(fld(this, f_filePath))]).

