% Generated Code Do Not Modify

jclass('JcAudioContentTypeData', 'JObject', [], [f_name = null], [], 'org.allbinary.audio', class).

jmethod('JcAudioContentTypeData', s, jclinit, [],
    [nop]).

    
jmethod('JcAudioContentTypeData', s, jnew, [l_name],
    [ret(alloc('JcAudioContentTypeData', jinit_JcAudioContentTypeData, [l_name], false))]).

jmethod('JcAudioContentTypeData', i, jinit_JcAudioContentTypeData, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcAudioContentTypeData', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

