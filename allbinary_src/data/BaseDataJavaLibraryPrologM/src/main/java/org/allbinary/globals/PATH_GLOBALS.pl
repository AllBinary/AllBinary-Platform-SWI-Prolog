% Generated Code Do Not Modify

jclass('JcPATH_GLOBALS', 'JObject', [], [f_DATA_PATH = null, f_INIT_PATH = null, f_VIEWS_PATH = null, f_LOG_PATH = null, f_BACKUP_PATH = null], ['instance' = null], 'org.allbinary.globals', class).

jmethod('JcPATH_GLOBALS', s, jclinit, [],
    [nop,
        set(sf('JcPATH_GLOBALS', 'instance'), new('JcPATH_GLOBALS', []))]).

    
jmethod('JcPATH_GLOBALS', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPATH_GLOBALS', 'instance'))]).

    
jmethod('JcPATH_GLOBALS', s, jnew, [],
    [ret(alloc('JcPATH_GLOBALS', jinit_JcPATH_GLOBALS, [], false))]).

jmethod('JcPATH_GLOBALS', i, jinit_JcPATH_GLOBALS, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_abPathData, scall('JcAbPathData', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, ["data"])),
        do(send(l_stringBuffer, jm_append, [fld(l_abPathData, f_SEPARATOR)])),
        set(fld(this, f_DATA_PATH), send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_DATA_PATH)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonStrings', jm_getInstance, []), f_INIT)])),
        do(send(l_stringBuffer, jm_append, [fld(l_abPathData, f_SEPARATOR)])),
        set(fld(this, f_INIT_PATH), send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_DATA_PATH)])),
        do(send(l_stringBuffer, jm_append, ["log"])),
        do(send(l_stringBuffer, jm_append, [fld(l_abPathData, f_SEPARATOR)])),
        set(fld(this, f_LOG_PATH), send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_DATA_PATH)])),
        do(send(l_stringBuffer, jm_append, ["backup"])),
        do(send(l_stringBuffer, jm_append, [fld(l_abPathData, f_SEPARATOR)])),
        set(fld(this, f_BACKUP_PATH), send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_INIT_PATH)])),
        do(send(l_stringBuffer, jm_append, ["views"])),
        do(send(l_stringBuffer, jm_append, [fld(l_abPathData, f_SEPARATOR)])),
        set(fld(this, f_VIEWS_PATH), send(l_stringBuffer, jm_toString, []))]).

