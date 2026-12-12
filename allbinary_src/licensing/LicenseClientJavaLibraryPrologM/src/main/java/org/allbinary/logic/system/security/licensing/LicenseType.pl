% Generated Code Do Not Modify

jclass('JcLicenseType', 'JObject', [], [f_name = null], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLicenseType', s, jclinit, [],
    [nop]).

    
jmethod('JcLicenseType', s, jnew, [l_name],
    [ret(alloc('JcLicenseType', jinit_JcLicenseType, [l_name], false))]).

jmethod('JcLicenseType', i, jinit_JcLicenseType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setName, [l_name]))]).

    
jmethod('JcLicenseType', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcLicenseType', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

