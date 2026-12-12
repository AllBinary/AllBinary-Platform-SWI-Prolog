% Generated Code Do Not Modify

jclass('JcImageOutputData', 'JObject', [], [], ['SAVE_PATH' = null], 'org.allbinary.input.automation', class).

jmethod('JcImageOutputData', s, jclinit, [],
    [nop,
        set(sf('JcImageOutputData', 'SAVE_PATH'), send(sendh(send(sendh(send(new('JcStringMaker', []), jm_append, [scall('JcSystem', jm_getProperty, ["user.dir"])]), jm_appendchar, [fld(scall('JcFilePathData', jm_getInstance, []), f_SEPARATORCHAR)], ['C']), jm_append, ["saves"]), jm_appendchar, [fld(scall('JcFilePathData', jm_getInstance, []), f_SEPARATORCHAR)], ['C']), jm_toString, []))]).

    
jmethod('JcImageOutputData', s, jnew, [],
    [ret(alloc('JcImageOutputData', jinit_JcImageOutputData, [], false))]).

jmethod('JcImageOutputData', i, jinit_JcImageOutputData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

