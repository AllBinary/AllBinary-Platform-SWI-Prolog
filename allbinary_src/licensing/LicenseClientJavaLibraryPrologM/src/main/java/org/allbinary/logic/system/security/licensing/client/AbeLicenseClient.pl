% Generated Code Do Not Modify

jclass('JcAbeLicenseClient', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_MINSERVERS = 0], [], 'org.allbinary.logic.system.security.licensing.client', class).

jmethod('JcAbeLicenseClient', s, jclinit, [],
    [nop]).

    
jmethod('JcAbeLicenseClient', s, jnew, [],
    [ret(alloc('JcAbeLicenseClient', jinit_JcAbeLicenseClient, [], false))]).

jmethod('JcAbeLicenseClient', i, jinit_JcAbeLicenseClient, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_MINSERVERS), 3)]).

    
jmethod('JcAbeLicenseClient', i, jm_get, [l_abeClientInformation],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_GET)])),
            local(l_xmlRpcAbeLicenseClient, new('JcXmlRpcAbeLicenseRetrievalClient', [l_abeClientInformation])),
            local(l_abeLicenseInterface, send(l_xmlRpcAbeLicenseClient, jm_get, [null])),
            local(l_licenseId, send(l_abeLicenseInterface, jm_getLicenseId, [])),
            local(l_servers, send(l_abeLicenseInterface, jm_getServers, [])),
            local(l_isNewLicenseId, false),
            local(l_isBetterServerList, false),
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(and(send(l_stringValidationUtil, jm_isEmpty, [send(l_abeClientInformation, jm_getLicenseId, [])]), not(send(l_abeClientInformation, jm_isSameId, [l_licenseId]))), [
                set(l_isNewLicenseId, true)], []),
            if(and(cmp(ge, send(l_servers, jm_size, []), fld(this, f_MINSERVERS)), send(l_abeClientInformation, jm_isLargerOrDifferentServerList, [l_servers])), [
                set(l_isBetterServerList, true)], []),
            if(or(l_isBetterServerList, l_isNewLicenseId), [
                local(l_initInfo, send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_read, [])),
                do(send(l_initInfo, jm_setLicenseId, [l_licenseId])),
                do(send(l_initInfo, jm_setServerList, [l_servers])),
                do(send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_write, [l_initInfo])),
                do(send(l_abeClientInformation, jm_init, []))], []),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, fld(fld(this, f_commonStrings), f_GET)])),
            ret(l_abeLicenseInterface)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

