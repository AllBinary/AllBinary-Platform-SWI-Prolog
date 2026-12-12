% Generated Code Do Not Modify

jclass('JcLicenseStrings', 'JObject', [], [f_LOCKED = null], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLicenseStrings', s, jclinit, [],
    [nop,
        set(sf('JcLicenseStrings', 'instance'), new('JcLicenseStrings', []))]).

jmethod('JcLicenseStrings', s, jnew, [],
    [ret(alloc('JcLicenseStrings', jinit_JcLicenseStrings, [], false))]).

jmethod('JcLicenseStrings', i, jinit_JcLicenseStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_LOCKED), "Demo Locked Feature")]).

    
jmethod('JcLicenseStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLicenseStrings', 'instance'))]).

