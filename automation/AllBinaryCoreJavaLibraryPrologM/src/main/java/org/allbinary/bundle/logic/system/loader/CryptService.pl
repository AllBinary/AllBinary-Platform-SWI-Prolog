% Generated Code Do Not Modify

jclass('JcCryptService', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_abCryptUtil = null], [], 'org.allbinary.bundle.logic.system.loader', class).

jmethod('JcCryptService', s, jclinit, [],
    [nop]).

    
jmethod('JcCryptService', s, jnew, [],
    [ret(alloc('JcCryptService', jinit_JcCryptService, [], false))]).

jmethod('JcCryptService', i, jinit_JcCryptService, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_abCryptUtil), scall('JcAbCryptUtil', jm_getInstance, [])),
        do(send(scall('JcGlobals', jm_getInstance, []), jm_init, [send(send(this, jm_getClass, []), jm_getClassLoader, []), "./"])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Set Globals: "), str(scall('JcURLGLOBALS', jm_getWebappPath, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcCryptService', i, jm_getDecryptedInputStream, [l_abeClientInformation, l_name, l_inputStream],
    [nop,
        try([
            local(l_key, send(scall('JcAbKeys', jm_getInstance, []), jm_getKey, [l_abeClientInformation, l_name])),
            local(l_decrypted, send(fld(this, f_abCryptUtil), jm_decrypt, [l_inputStream, l_key])),
            ret(new('JcByteArrayInputStream', [l_decrypted]))], [c(['JcLicensingException'], l_e, [
            do(send(this, jm_showLicenseDialog, [l_abeClientInformation, l_e]))]), c(['JcException'], l_e, [
            do(send(this, jm_showLicenseDialog, [l_abeClientInformation, l_e]))])], none),
        ret(null)]).

    
jmethod('JcCryptService', i, jm_showLicenseDialog, [l_abeClientInformation, l_e],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e])),
            local(l_basicTextJDialog, new('JcBasicTextJDialog', [send(l_e, jm_getMessage, [])])),
            try([
                local(l_abeLicenseInterface, send(scall('JcAbeLicenseInterfaceFactory', jm_getInstance, []), jm_getLicenseInstance, [l_abeClientInformation])),
                if(ne(l_abeLicenseInterface, scall('JcAbeNoLicense', jm_getInstance, [])), [
                    if(send(l_abeLicenseInterface, jm_isValid, []), [
                        do(send(l_basicTextJDialog, jm_setText, ["Subscription Invalid"]))], [])], [])], [c(['JcLicensingException'], l_e2, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e2]))])], none),
            do(send(l_basicTextJDialog, jm_addCloseListener, [new('JcExitCloseListener', [])])),
            do(send(l_basicTextJDialog, jm_setVisible, [true]))], [c(['JcException'], l_e3, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e3]))])], none)]).

