% Generated Code Do Not Modify

jclass('JcAbeClientInformationData', 'JObject', [], [f_KEY = null, f_NAME = null, f_VERSION = null, f_SPECIALNAME = null, f_LICENSEID = null, f_LICENSE_TYPE = null, f_PREVIOUSLICENSEID = null, f_OSNAME = null, f_OSARCH = null, f_OSVERSION = null, f_OS = null, f_HARDWARE = null, f_LICENSESERVERS = null, f_NEWLICENSE = null, f_ISNEW = null, f_SPECIAL = null], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcAbeClientInformationData', s, jclinit, [],
    [nop,
        set(sf('JcAbeClientInformationData', 'instance'), new('JcAbeClientInformationData', []))]).

    
jmethod('JcAbeClientInformationData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbeClientInformationData', 'instance'))]).

    
jmethod('JcAbeClientInformationData', s, jnew, [],
    [ret(alloc('JcAbeClientInformationData', jinit_JcAbeClientInformationData, [], false))]).

jmethod('JcAbeClientInformationData', i, jinit_JcAbeClientInformationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_KEY), "KEY"),
        set(fld(this, f_NAME), "NAME"),
        set(fld(this, f_VERSION), "VERSION"),
        set(fld(this, f_SPECIALNAME), "SPECIALNAME"),
        set(fld(this, f_LICENSEID), "LICENSEID"),
        set(fld(this, f_LICENSE_TYPE), "LICENSETYPE"),
        set(fld(this, f_PREVIOUSLICENSEID), "PREVIOUSLICENSEID"),
        set(fld(this, f_OSNAME), "OSNAME"),
        set(fld(this, f_OSARCH), "OSARCH"),
        set(fld(this, f_OSVERSION), "OSVERSION"),
        set(fld(this, f_OS), "OS"),
        set(fld(this, f_HARDWARE), "HARDWARE"),
        set(fld(this, f_LICENSESERVERS), "LICENSESERVERS"),
        set(fld(this, f_NEWLICENSE), "NEWLICENSE"),
        set(fld(this, f_ISNEW), "ISNEW"),
        set(fld(this, f_SPECIAL), "SPECIAL")]).

