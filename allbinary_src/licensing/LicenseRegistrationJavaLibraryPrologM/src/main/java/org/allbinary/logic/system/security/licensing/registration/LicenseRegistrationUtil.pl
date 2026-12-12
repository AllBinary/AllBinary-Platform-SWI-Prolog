% Generated Code Do Not Modify

jclass('JcLicenseRegistrationUtil', 'JObject', [], [], [], 'org.allbinary.logic.system.security.licensing.registration', class).

jmethod('JcLicenseRegistrationUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcLicenseRegistrationUtil', s, jnew, [],
    [ret(alloc('JcLicenseRegistrationUtil', jinit_JcLicenseRegistrationUtil, [], false))]).

jmethod('JcLicenseRegistrationUtil', i, jinit_JcLicenseRegistrationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLicenseRegistrationUtil', s, jm_process, [l_abeClientInformation, l_registrationId],
    [nop,
        try([
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_put, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)), str("License Registration")), "LicenseRegistrationUtil", fld(l_commonStrings, f_PROCESS)])),
            local(l_registrationConfiguration, scall('JcRegistrationConfiguration', jm_getInstance, [])),
            do(send(l_registrationConfiguration, jm_setRegistrationCode, [l_registrationId])),
            do(send(l_registrationConfiguration, jm_write, [])),
            local(l_hashtable, send(l_abeClientInformation, jm_toHashtable, [])),
            do(send(l_hashtable, jm_put, [fld(scall('JcRegistrationConfiguration', jm_getInstance, []), f_NAME), l_registrationId])),
            do(send(l_hashtable, jm_put, ["message", send(scall('JcSpecialMessageUtil', jm_getInstance, []), jm_get, [])])),
            do(send(new('JcXmlRpcRemoteLicenseRegistrationClient', [l_abeClientInformation]), jm_get, [l_hashtable]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["License Registration Exception", "LicenseRegistrationUtil", "License Registration", l_e]))])], none)]).

