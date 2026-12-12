% Generated Code Do Not Modify

jclass('JcAbeClientInformation', 'JcClientInformation', [], [f_logUtil = null], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcAbeClientInformation', s, jclinit, [],
    [nop,
        do(scall('JcClientInformation', jclinit, []))]).

    
jmethod('JcAbeClientInformation', s, jnew, [l_name, l_version, l_specialName, l_shortName],
    [ret(alloc('JcAbeClientInformation', jinit_JcAbeClientInformation, [l_name, l_version, l_specialName, l_shortName], false))]).

jmethod('JcAbeClientInformation', i, jinit_JcAbeClientInformation, [l_name, l_version, l_specialName, l_shortName],
    [nop,
        do(nv(this, 'JcClientInformation', jinit_JcClientInformation, [l_name, l_version, l_specialName, l_shortName])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcAbeClientInformation', i, jm_init, [],
    [nop,
        try([
            do(send(this, jm_setOperatingSystemInterface, [send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])])),
            local(l_licenseInitInfo, send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_read, [])),
            do(send(this, jm_setLicenseId, [send(l_licenseInitInfo, jm_getLicenseId, [])])),
            do(send(this, jm_setLicenseServers, [send(l_licenseInitInfo, jm_getServerList, [])])),
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(send(l_stringValidationUtil, jm_isEmpty, [send(this, jm_getLicenseId, [])]), [
                local(l_NONE, "No License Id"),
                do(send(this, jm_setLicenseId, [l_NONE]))], []),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, ["Special Name: "]), jm_append, [send(this, jm_getSpecialName, [])]), jm_toString, []), this, fld(l_commonStrings, f_CONSTRUCTOR)]))], [c(['JcException'], l_e, [
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none)]).

