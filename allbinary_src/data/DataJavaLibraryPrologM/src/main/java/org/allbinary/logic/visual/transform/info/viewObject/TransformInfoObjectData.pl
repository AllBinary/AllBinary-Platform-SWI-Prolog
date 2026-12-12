% Generated Code Do Not Modify

jclass('JcTransformInfoObjectData', 'JObject', [], [f_UNCRYPTED_EXTENSION = null, f_ENCRYPTED_EXTENSION = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info.viewObject', class).

jmethod('JcTransformInfoObjectData', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoObjectData', 'instance'), new('JcTransformInfoObjectData', []))]).

    
jmethod('JcTransformInfoObjectData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoObjectData', 'instance'))]).

    
jmethod('JcTransformInfoObjectData', s, jnew, [],
    [ret(alloc('JcTransformInfoObjectData', jinit_JcTransformInfoObjectData, [], false))]).

jmethod('JcTransformInfoObjectData', i, jinit_JcTransformInfoObjectData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_UNCRYPTED_EXTENSION), "class"),
        set(fld(this, f_ENCRYPTED_EXTENSION), "abw")]).

