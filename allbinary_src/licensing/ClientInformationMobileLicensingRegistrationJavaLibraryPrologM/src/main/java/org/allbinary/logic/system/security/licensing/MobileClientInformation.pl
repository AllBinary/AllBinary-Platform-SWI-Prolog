% Generated Code Do Not Modify

jclass('JcMobileClientInformation', 'JcAbeClientInformation', [], [], ['DESC' = null, 'ANDROID_DESC' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcMobileClientInformation', s, jclinit, [],
    [nop,
        do(scall('JcAbeClientInformation', jclinit, [])),
        set(sf('JcMobileClientInformation', 'DESC'), "Mobile"),
        set(sf('JcMobileClientInformation', 'ANDROID_DESC'), cat(str("Android"), str(sf('JcMobileClientInformation', 'DESC'))))]).

    
jmethod('JcMobileClientInformation', s, jnew, [l_name, l_version, l_specialName, l_shortName],
    [ret(alloc('JcMobileClientInformation', jinit_JcMobileClientInformation, [l_name, l_version, l_specialName, l_shortName], false))]).

jmethod('JcMobileClientInformation', i, jinit_JcMobileClientInformation, [l_name, l_version, l_specialName, l_shortName],
    [nop,
        do(nv(this, 'JcAbeClientInformation', jinit_JcAbeClientInformation, [l_name, l_version, send(send(send(send(new('JcStringMaker', []), jm_append, [l_specialName]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [send(scall('JcPartnerIdentifierFileUtil', jm_getInstance, []), jm_get, [])]), jm_toString, []), l_shortName])),
        local(l_string, send(this, jm_getSpecialName, [])),
        local(l_number, send(l_string, jm_substring, [bin(i, sub, send(l_string, jm_length, []), 1)])),
        if(eq(scall('JcInteger', jm_getInteger, [l_number]), null), [
            do(send(this, jm_setHardSale, [false]))], []),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        if(send(this, jm_isHardSale, []), [
            do(send(fld(this, f_logUtil), jm_putF, ["Use Hard Coded Selling", this, fld(l_commonStrings, f_CONSTRUCTOR)]))], [
            do(send(fld(this, f_logUtil), jm_putF, ["Don't Use Hard Coded Selling", this, fld(l_commonStrings, f_CONSTRUCTOR)]))])]).

    
jmethod('JcMobileClientInformation', i, jm_toHashtable, [],
    [nop,
        local(l_hashtable, sup(this, 'JcAbeClientInformation', jm_toHashtable, [])),
        local(l_registrationConfiguration, scall('JcRegistrationConfiguration', jm_getInstance, [])),
        do(send(l_hashtable, jm_put, [fld(l_registrationConfiguration, f_NAME), send(l_registrationConfiguration, jm_getRegistrationCode, [])])),
        ret(l_hashtable)]).

