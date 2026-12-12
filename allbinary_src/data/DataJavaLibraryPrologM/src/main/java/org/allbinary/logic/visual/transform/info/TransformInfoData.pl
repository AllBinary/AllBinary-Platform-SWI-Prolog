% Generated Code Do Not Modify

jclass('JcTransformInfoData', 'JObject', [], [f_PARENT = null, f_MAPPED = null, f_NAME = null, f_DESCRIPTION = null, f_CATEGORY = null, f_OBJECTFILENAME = null, f_OBJECT = null, f_OBJECTCONFIGFILENAME = null, f_OBJECTCONFIG = null, f_TEMPLATEFILENAME = null, f_TEMPLATE = null, f_DATAFILENAME = null, f_DATA = null, f_LABEL = null, f_OWNER = null, f_PARTIAL = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoData', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoData', 'instance'), new('JcTransformInfoData', []))]).

    
jmethod('JcTransformInfoData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoData', 'instance'))]).

    
jmethod('JcTransformInfoData', s, jnew, [],
    [ret(alloc('JcTransformInfoData', jinit_JcTransformInfoData, [], false))]).

jmethod('JcTransformInfoData', i, jinit_JcTransformInfoData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PARENT), "TRANSFORM_INFO_PARENT"),
        set(fld(this, f_MAPPED), "TRANSFORM_INFO_MAPPED"),
        set(fld(this, f_NAME), "TRANSFORM_INFO_NAME"),
        set(fld(this, f_DESCRIPTION), "TRANSFORM_INFO_DESCRIPTION"),
        set(fld(this, f_CATEGORY), "TRANSFORM_INFO_CATEGORY"),
        set(fld(this, f_OBJECTFILENAME), "TRANSFORM_INFO_OBJECTFILENAME"),
        set(fld(this, f_OBJECT), "TRANSFORM_INFO_OBJECT"),
        set(fld(this, f_OBJECTCONFIGFILENAME), "TRANSFORM_INFO_OBJECTCONFIGFILENAME"),
        set(fld(this, f_OBJECTCONFIG), "TRANSFORM_INFO_OBJECTCONFIG"),
        set(fld(this, f_TEMPLATEFILENAME), "TRANSFORM_INFO_TEMPLATEFILENAME"),
        set(fld(this, f_TEMPLATE), "TRANSFORM_INFO_TEMPLATE"),
        set(fld(this, f_DATAFILENAME), "TRANSFORM_INFO_DATAFILENAME"),
        set(fld(this, f_DATA), "TRANSFORM_INFO_DATA"),
        set(fld(this, f_LABEL), "TRANSFORM_INFO_LABEL"),
        set(fld(this, f_OWNER), cat(str("OWNER_"), str(fld(this, f_NAME)))),
        set(fld(this, f_PARTIAL), cat(str("PARTIAL_"), str(fld(this, f_NAME))))]).

