% Generated Code Do Not Modify

jclass('JcOperatingSystems', 'JObject', [], [f_LINUX = null, f_WINDOWS = null, f_SOLARIS = null, f_WINDOWS2000 = null, f_WINDOWS_NT = null, f_WINDOWS_10 = null, f_WINDOWS_11 = null, f_WINDOWS_VISTA = null, f_WINDOWS_XP = null, f_ANDROID = null, f_HARMONY = null, f_unknownSpecificOSAllowed = false], ['instance' = null], 'org.allbinary.logic.system.os', class).

jmethod('JcOperatingSystems', s, jclinit, [],
    [nop,
        set(sf('JcOperatingSystems', 'instance'), new('JcOperatingSystems', []))]).

    
jmethod('JcOperatingSystems', s, jnew, [],
    [ret(alloc('JcOperatingSystems', jinit_JcOperatingSystems, [], false))]).

jmethod('JcOperatingSystems', i, jinit_JcOperatingSystems, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_LINUX), "Linux"),
        set(fld(this, f_WINDOWS), "Windows"),
        set(fld(this, f_SOLARIS), "Solaris"),
        set(fld(this, f_WINDOWS2000), "Windows 2000"),
        set(fld(this, f_WINDOWS_NT), "Windows NT"),
        set(fld(this, f_WINDOWS_10), "Windows 10"),
        set(fld(this, f_WINDOWS_11), "Windows 11"),
        set(fld(this, f_WINDOWS_VISTA), "Windows Vista"),
        set(fld(this, f_WINDOWS_XP), "Windows XP"),
        set(fld(this, f_ANDROID), fld(this, f_LINUX)),
        set(fld(this, f_HARMONY), "HarmonyOS"),
        set(fld(this, f_unknownSpecificOSAllowed), true)]).

    
jmethod('JcOperatingSystems', i, jm_isUnknownSpecificOSAllowed, [],
    [nop,
        ret(fld(this, f_unknownSpecificOSAllowed))]).

    
jmethod('JcOperatingSystems', i, jm_setUnknownSpecificOSAllowed, [l_aUnknownSpecificOSAllowed],
    [nop,
        set(fld(this, f_unknownSpecificOSAllowed), l_aUnknownSpecificOSAllowed)]).

    
jmethod('JcOperatingSystems', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOperatingSystems', 'instance'))]).

