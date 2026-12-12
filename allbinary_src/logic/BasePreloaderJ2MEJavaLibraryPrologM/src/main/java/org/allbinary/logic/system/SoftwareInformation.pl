% Generated Code Do Not Modify

jclass('JcSoftwareInformation', 'JObject', [], [f_name = null, f_shortName = null, f_version = null], [], 'org.allbinary.logic.system', class).

jmethod('JcSoftwareInformation', s, jclinit, [],
    [nop]).

    
jmethod('JcSoftwareInformation', s, jnew, [l_name, l_version, l_shortName],
    [ret(alloc('JcSoftwareInformation', jinit_JcSoftwareInformation, [l_name, l_version, l_shortName], false))]).

jmethod('JcSoftwareInformation', i, jinit_JcSoftwareInformation, [l_name, l_version, l_shortName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_version), l_version),
        set(fld(this, f_shortName), send(send(send(new('JcStringMaker', []), jm_append, [l_shortName]), jm_append, [scall('JcKotlinUtil', jm_getShortName, [])]), jm_toString, []))]).

    
jmethod('JcSoftwareInformation', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcSoftwareInformation', i, jm_getVersion, [],
    [nop,
        ret(fld(this, f_version))]).

    
jmethod('JcSoftwareInformation', i, jm_toShortString, [],
    [nop,
        ret(fld(this, f_shortName))]).

    
jmethod('JcSoftwareInformation', i, jm_toString, [],
    [nop,
        local(l_NAME, "Name: "),
        local(l_VERSION, "Version: "),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [l_NAME])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [l_VERSION])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getVersion, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

