% Generated Code Do Not Modify

jclass('JcTransformInfoDataData', 'JObject', [], [f_UNCRYPTED_EXTENSION = null, f_ENCRYPTED_EXTENSION = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info.data', class).

jmethod('JcTransformInfoDataData', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoDataData', 'instance'), new('JcTransformInfoDataData', []))]).

    
jmethod('JcTransformInfoDataData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoDataData', 'instance'))]).

    
jmethod('JcTransformInfoDataData', s, jnew, [],
    [ret(alloc('JcTransformInfoDataData', jinit_JcTransformInfoDataData, [], false))]).

jmethod('JcTransformInfoDataData', i, jinit_JcTransformInfoDataData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_UNCRYPTED_EXTENSION), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_UNCRYPTED_EXTENSION)),
        set(fld(this, f_ENCRYPTED_EXTENSION), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_ENCRYPTED_EXTENSION))]).

