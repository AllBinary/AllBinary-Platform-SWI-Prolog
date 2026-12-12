% Generated Code Do Not Modify

jclass('JcLicenseInitInfo', 'JObject', [], [f_id = null, f_serverVector = null], [], 'org.allbinary.business.init', class).

jmethod('JcLicenseInitInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcLicenseInitInfo', s, jnew, [],
    [ret(alloc('JcLicenseInitInfo', jinit_JcLicenseInitInfo, [], false))]).

jmethod('JcLicenseInitInfo', i, jinit_JcLicenseInitInfo, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_id), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_serverVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcLicenseInitInfo', i, jm_getLicenseId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcLicenseInitInfo', i, jm_getServer, [l_index],
    [nop,
        ret(idx(fld(fld(this, f_serverVector), f_objectArray), l_index))]).

    
jmethod('JcLicenseInitInfo', i, jm_getNumberOfServers, [],
    [nop,
        ret(send(fld(this, f_serverVector), jm_size, []))]).

    
jmethod('JcLicenseInitInfo', i, jm_setLicenseId, [l_value],
    [nop,
        set(fld(this, f_id), l_value)]).

    
jmethod('JcLicenseInitInfo', i, jm_clearServers, [],
    [nop,
        set(fld(this, f_serverVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcLicenseInitInfo', i, jm_setServer, [l_value, l_index],
    [nop,
        do(send(fld(this, f_serverVector), jm_addAt, [l_index, l_value]))]).

    
jmethod('JcLicenseInitInfo', i, jm_addServer, [l_value],
    [nop,
        do(send(fld(this, f_serverVector), jm_add, [l_value]))]).

    
jmethod('JcLicenseInitInfo', i, jm_getServerList, [],
    [nop,
        ret(fld(this, f_serverVector))]).

    
jmethod('JcLicenseInitInfo', i, jm_setServerList, [l_servers],
    [nop,
        if(eq(scall('JcDebugFactory', jm_getInstance, []), scall('JcNoDebug', jm_getInstance, [])), [
            set(fld(this, f_serverVector), l_servers)], [])]).

