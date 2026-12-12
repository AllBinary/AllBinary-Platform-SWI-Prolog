% Generated Code Do Not Modify

jclass('JcAbeClientLicense', 'JObject', ['JcAbeLicenseInterface'], [f_hashtable = null, f_id = null, f_servers = null, f_special = null, f_licenseType = null], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcAbeClientLicense', s, jclinit, [],
    [nop]).

    
jmethod('JcAbeClientLicense', s, jnew, [l_hashtable],
    [ret(alloc('JcAbeClientLicense', jinit_JcAbeClientLicense, [l_hashtable], false))]).

jmethod('JcAbeClientLicense', i, jinit_JcAbeClientLicense, [l_hashtable],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        local(l_abeClientInformationData, scall('JcAbeClientInformationData', jm_getInstance, [])),
        local(l_keyValue, send(l_hashtable, jm_get, [fld(l_abeClientInformationData, f_KEY)])),
        if(ne(l_keyValue, null), [
            if(isstr(l_keyValue), [
                do(send(fld(this, f_hashtable), jm_put, [fld(l_abeClientInformationData, f_KEY), l_keyValue]))], [])], []),
        set(fld(this, f_id), send(l_hashtable, jm_get, [fld(l_abeClientInformationData, f_LICENSEID)])),
        local(l_vector, send(l_hashtable, jm_get, [fld(l_abeClientInformationData, f_LICENSESERVERS)])),
        set(fld(this, f_servers), new('JcBasicArrayListD', [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(fld(this, f_servers), jm_add, [send(l_vector, jm_get, [l_index])]))]),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        do(send(this, jm_setSpecial, [send(l_stringUtil, jm_getNonNull, [send(l_hashtable, jm_get, [fld(l_abeClientInformationData, f_SPECIAL)])])])),
        local(l_licenseTypeString, send(l_stringUtil, jm_getNonNull, [send(l_hashtable, jm_get, [fld(l_abeClientInformationData, f_LICENSE_TYPE)])])),
        set(fld(this, f_licenseType), send(scall('JcLicenseTypeFactory', jm_getInstance, []), jm_getInstance, [l_licenseTypeString]))]).

    
jmethod('JcAbeClientLicense', s, jm_hasRequiredKeys, [l_resultHashtable],
    [nop,
        local(l_abeClientInformationData, scall('JcAbeClientInformationData', jm_getInstance, [])),
        if(and(and(and(send(l_resultHashtable, jm_containsKey, [fld(l_abeClientInformationData, f_LICENSEID)]), send(l_resultHashtable, jm_containsKey, [fld(l_abeClientInformationData, f_LICENSESERVERS)])), send(l_resultHashtable, jm_containsKey, [fld(l_abeClientInformationData, f_KEY)])), send(l_resultHashtable, jm_containsKey, [fld(l_abeClientInformationData, f_LICENSE_TYPE)])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcAbeClientLicense', i, jm_hasKey, [],
    [nop,
        ret(send(this, jm_isValid, []))]).

    
jmethod('JcAbeClientLicense', i, jm_getKey, [l_keyName],
    [nop,
        ret(send(fld(this, f_hashtable), jm_get, [l_keyName]))]).

    
jmethod('JcAbeClientLicense', i, jm_getLicenseId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcAbeClientLicense', i, jm_getServers, [],
    [nop,
        ret(fld(this, f_servers))]).

    
jmethod('JcAbeClientLicense', i, jm_isValid, [],
    [nop,
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [send(this, jm_getKey, [fld(scall('JcAbeClientInformationData', jm_getInstance, []), f_KEY)])])), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAbeClientLicense', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_BREAK, "<br/>"),
        do(send(l_stringBuffer, jm_append, ["License Id: "])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getLicenseId, [])])),
        do(send(l_stringBuffer, jm_append, [l_BREAK])),
        do(send(l_stringBuffer, jm_append, ["Is Valid: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isValid, [])])),
        do(send(l_stringBuffer, jm_append, [l_BREAK])),
        do(send(l_stringBuffer, jm_append, ["Keys: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_hashtable), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [l_BREAK])),
        local(l_serverVector, send(this, jm_getServers, [])),
        local(l_size, send(l_serverVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_nextServerString, send(l_serverVector, jm_get, [l_index])),
            do(send(l_stringBuffer, jm_append, ["Server: "])),
            do(send(l_stringBuffer, jm_append, [l_nextServerString])),
            do(send(l_stringBuffer, jm_append, [l_BREAK]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcAbeClientLicense', i, jm_setSpecial, [l_special],
    [nop,
        set(fld(this, f_special), l_special)]).

    
jmethod('JcAbeClientLicense', i, jm_getSpecial, [],
    [nop,
        ret(fld(this, f_special))]).

    
jmethod('JcAbeClientLicense', i, jm_getLicenseType, [],
    [nop,
        ret(fld(this, f_licenseType))]).

