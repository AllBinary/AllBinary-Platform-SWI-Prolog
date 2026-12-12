% Generated Code Do Not Modify

jclass('JcMediaData', 'JObject', [], [f_name = null, f_type = null, f_extension = null], ['hashMap' = null], 'org.allbinary.logic.visual.media', class).

jmethod('JcMediaData', s, jclinit, [],
    [nop,
        set(sf('JcMediaData', 'hashMap'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, []))]).

    
jmethod('JcMediaData', s, jnew, [l_a_Name],
    [ret(alloc('JcMediaData', jinit_JcMediaData, [l_a_Name], false))]).

jmethod('JcMediaData', i, jinit_JcMediaData, [l_a_Name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_a_Name),
        set(fld(this, f_extension), cat(str("."), str(fld(this, f_name)))),
        set(fld(this, f_type), fld(scall('JcMediaTypeData', jm_getInstance, []), f_NOT_RESIZABLE_MEDIA)),
        do(send(sf('JcMediaData', 'hashMap'), jm_put, [l_a_Name, this]))]).

    
jmethod('JcMediaData', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcMediaData', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcMediaData', i, jm_getExtension, [],
    [nop,
        ret(fld(this, f_extension))]).

    
jmethod('JcMediaData', i, jm_isConvertableTo, [l_mediaData],
    [nop,
        if(and(eq(this, fld(scall('JcMediaDataFactory', jm_getInstance, []), f_GIF)), eq(l_mediaData, fld(scall('JcMediaDataFactory', jm_getInstance, []), f_JPG))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcMediaData', i, jm_toString, [],
    [nop,
        ret(send(this, jm_getName, []))]).

    
jmethod('JcMediaData', s, jm_get, [l_a_Name],
    [nop,
        local(l_mediaData, send(sf('JcMediaData', 'hashMap'), jm_get, [l_a_Name])),
        if(ne(l_mediaData, null), [
            ret(l_mediaData)], [
            throw(new('JcException', ["No Such MediaData"]))])]).

    
jmethod('JcMediaData', s, jm_getDefault, [],
    [nop,
        ret(fld(scall('JcMediaDataFactory', jm_getInstance, []), f_JPG))]).

    
jmethod('JcMediaData', s, jm_toHashMap, [],
    [nop,
        ret(sf('JcMediaData', 'hashMap'))]).

