% Generated Code Do Not Modify

jclass('JcPlatformRecordIdUtil', 'JObject', [], [f_PLATFORM_SHORT_NAME = null], ['instance' = null], 'org.allbinary.persistance', class).

jmethod('JcPlatformRecordIdUtil', s, jclinit, [],
    [nop,
        set(sf('JcPlatformRecordIdUtil', 'instance'), new('JcPlatformRecordIdUtil', []))]).

jmethod('JcPlatformRecordIdUtil', s, jnew, [],
    [ret(alloc('JcPlatformRecordIdUtil', jinit_JcPlatformRecordIdUtil, [], false))]).

jmethod('JcPlatformRecordIdUtil', i, jinit_JcPlatformRecordIdUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PLATFORM_SHORT_NAME), "HTML")]).

    
jmethod('JcPlatformRecordIdUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPlatformRecordIdUtil', 'instance'))]).

    
jmethod('JcPlatformRecordIdUtil', i, jm_getRecordId, [l_abeClientInformation, l_baseRecordId],
    [nop,
        ret(send(send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_abeClientInformation, jm_toShortString, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_UNDERSCORE)]), jm_append, [fld(this, f_PLATFORM_SHORT_NAME)]), jm_append, [l_baseRecordId]), jm_toString, []))]).

