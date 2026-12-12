% Generated Code Do Not Modify

jclass('JcLicenseTypeFactory', 'JObject', [], [f_UNKNOWN = null, f_DEMO = null, f_NORMAL = null], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLicenseTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcLicenseTypeFactory', 'instance'), new('JcLicenseTypeFactory', []))]).

jmethod('JcLicenseTypeFactory', s, jnew, [],
    [ret(alloc('JcLicenseTypeFactory', jinit_JcLicenseTypeFactory, [], false))]).

jmethod('JcLicenseTypeFactory', i, jinit_JcLicenseTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_UNKNOWN), new('JcLicenseType', [fld(scall('JcCommonStrings', jm_getInstance, []), f_UNKNOWN)])),
        set(fld(this, f_DEMO), new('JcLicenseType', ["Demo"])),
        set(fld(this, f_NORMAL), new('JcLicenseType', ["Normal"]))]).

    
jmethod('JcLicenseTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLicenseTypeFactory', 'instance'))]).

    
jmethod('JcLicenseTypeFactory', i, jm_getInstance, [l_name],
    [nop,
        if(eq(send(send(fld(this, f_DEMO), jm_getName, []), jm_compareTo, [l_name]), 0), [
            ret(fld(this, f_DEMO))], [
            if(eq(send(send(fld(this, f_NORMAL), jm_getName, []), jm_compareTo, [l_name]), 0), [
            ret(fld(this, f_NORMAL))], [])]),
        ret(fld(this, f_UNKNOWN))]).

