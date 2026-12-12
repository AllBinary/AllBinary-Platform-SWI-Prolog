% Generated Code Do Not Modify

jclass('JcMediaTypeData', 'JObject', [], [f_RESIZABLE_MEDIA = null, f_NOT_RESIZABLE_MEDIA = null], ['instance' = null], 'org.allbinary.logic.visual.media', class).

jmethod('JcMediaTypeData', s, jclinit, [],
    [nop,
        set(sf('JcMediaTypeData', 'instance'), new('JcMediaTypeData', []))]).

    
jmethod('JcMediaTypeData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMediaTypeData', 'instance'))]).

    
jmethod('JcMediaTypeData', s, jnew, [],
    [ret(alloc('JcMediaTypeData', jinit_JcMediaTypeData, [], false))]).

jmethod('JcMediaTypeData', i, jinit_JcMediaTypeData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_RESIZABLE_MEDIA), "RESIZABLE_MEDIA"),
        set(fld(this, f_NOT_RESIZABLE_MEDIA), "NOT_RESIZABLE_MEDIA")]).

