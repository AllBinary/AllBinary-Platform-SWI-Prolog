% Generated Code Do Not Modify

jclass('JcTransformInfoObjectConfigData', 'JObject', [], [f_NAME = null, f_VARKEY = null, f_UNCRYPTED_EXTENSION = null, f_ENCRYPTED_EXTENSION = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info.objectConfig', class).

jmethod('JcTransformInfoObjectConfigData', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoObjectConfigData', 'instance'), new('JcTransformInfoObjectConfigData', []))]).

    
jmethod('JcTransformInfoObjectConfigData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoObjectConfigData', 'instance'))]).

    
jmethod('JcTransformInfoObjectConfigData', s, jnew, [],
    [ret(alloc('JcTransformInfoObjectConfigData', jinit_JcTransformInfoObjectConfigData, [], false))]).

jmethod('JcTransformInfoObjectConfigData', i, jinit_JcTransformInfoObjectConfigData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "OBJECTCONFIG_NAME"),
        set(fld(this, f_VARKEY), "$"),
        set(fld(this, f_UNCRYPTED_EXTENSION), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_UNCRYPTED_EXTENSION)),
        set(fld(this, f_ENCRYPTED_EXTENSION), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_ENCRYPTED_EXTENSION))]).

