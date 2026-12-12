% Generated Code Do Not Modify

jclass('JcMediaIOUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.visual.media', class).

jmethod('JcMediaIOUtil', s, jclinit, [],
    [nop,
        set(sf('JcMediaIOUtil', 'instance'), new('JcMediaIOUtil', []))]).

jmethod('JcMediaIOUtil', s, jnew, [],
    [ret(alloc('JcMediaIOUtil', jinit_JcMediaIOUtil, [], false))]).

jmethod('JcMediaIOUtil', i, jinit_JcMediaIOUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMediaIOUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMediaIOUtil', 'instance'))]).

    
jmethod('JcMediaIOUtil', i, jm_getReaderFormatNames, [],
    [nop,
        ret(scall('JcImageIO', jm_getReaderFormatNames, []))]).

    
jmethod('JcMediaIOUtil', i, jm_getWriterFormatNames, [],
    [nop,
        ret(scall('JcImageIO', jm_getWriterFormatNames, []))]).

