% Generated Code Do Not Modify

jclass('JcAbeNoLicense', 'JObject', ['JcAbeLicenseInterface'], [f_serverVector = null], ['abeNoLicense' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcAbeNoLicense', s, jclinit, [],
    [nop,
        set(sf('JcAbeNoLicense', 'abeNoLicense'), new('JcAbeNoLicense', []))]).

    
jmethod('JcAbeNoLicense', s, jnew, [],
    [ret(alloc('JcAbeNoLicense', jinit_JcAbeNoLicense, [], false))]).

jmethod('JcAbeNoLicense', i, jinit_JcAbeNoLicense, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_serverVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcAbeNoLicense', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbeNoLicense', 'abeNoLicense'))]).

    
jmethod('JcAbeNoLicense', i, jm_hasKey, [],
    [nop,
        ret(false)]).

    
jmethod('JcAbeNoLicense', i, jm_getKey, [l_keyName],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcAbeNoLicense', i, jm_getLicenseId, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcAbeNoLicense', i, jm_getSpecial, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcAbeNoLicense', i, jm_getServers, [],
    [nop,
        ret(fld(this, f_serverVector))]).

    
jmethod('JcAbeNoLicense', i, jm_isValid, [],
    [nop,
        ret(false)]).

    
jmethod('JcAbeNoLicense', i, jm_getLicenseType, [],
    [nop,
        ret(fld(scall('JcLicenseTypeFactory', jm_getInstance, []), f_UNKNOWN))]).

