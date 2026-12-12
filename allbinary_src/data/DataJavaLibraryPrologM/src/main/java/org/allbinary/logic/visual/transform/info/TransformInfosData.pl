% Generated Code Do Not Modify

jclass('JcTransformInfosData', 'JObject', [], [f_NAME = null, f_GROUP = null, f_ALL = null, f_PREVIEW = null, f_SMALL_PREVIEW = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfosData', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfosData', 'instance'), new('JcTransformInfosData', []))]).

    
jmethod('JcTransformInfosData', s, jnew, [],
    [ret(alloc('JcTransformInfosData', jinit_JcTransformInfosData, [], false))]).

jmethod('JcTransformInfosData', i, jinit_JcTransformInfosData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "TRANSFORM_INFOS_NAME"),
        set(fld(this, f_GROUP), "TRANSFORM_INFOS_GROUP"),
        set(fld(this, f_ALL), "TRANSFORM_INFOS_ALL"),
        set(fld(this, f_PREVIEW), "TRANSFORM_INFOS_PREVIEW"),
        set(fld(this, f_SMALL_PREVIEW), "TRANSFORM_INFOS_SMALL_PREVIEW")]).

    
jmethod('JcTransformInfosData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfosData', 'instance'))]).

