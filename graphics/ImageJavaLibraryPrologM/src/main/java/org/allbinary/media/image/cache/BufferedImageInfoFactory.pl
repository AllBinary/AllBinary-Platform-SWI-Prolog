% Generated Code Do Not Modify

jclass('JcBufferedImageInfoFactory', 'JObject', [], [], ['hashMap' = null], 'org.allbinary.media.image.cache', class).

jmethod('JcBufferedImageInfoFactory', s, jclinit, [],
    [nop,
        set(sf('JcBufferedImageInfoFactory', 'hashMap'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, []))]).

    
jmethod('JcBufferedImageInfoFactory', s, jnew, [],
    [ret(alloc('JcBufferedImageInfoFactory', jinit_JcBufferedImageInfoFactory, [], false))]).

jmethod('JcBufferedImageInfoFactory', i, jinit_JcBufferedImageInfoFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBufferedImageInfoFactory', s, jm_getInstance, [l_width, l_height, l_type],
    [nop,
        local(l_stringbuffer, new('JcStringMaker', [])),
        do(send(l_stringbuffer, jm_appendint, [l_width])),
        do(send(l_stringbuffer, jm_appendint, [l_height])),
        do(send(l_stringbuffer, jm_appendint, [l_type])),
        local(l_key, send(l_stringbuffer, jm_toString, [])),
        local(l_bufferedImageInfo, send(sf('JcBufferedImageInfoFactory', 'hashMap'), jm_get, [l_key])),
        if(eq(l_bufferedImageInfo, null), [
            set(l_bufferedImageInfo, new('JcBufferedImageInfo', [l_width, l_height, l_type])),
            do(send(sf('JcBufferedImageInfoFactory', 'hashMap'), jm_put, [l_key, l_bufferedImageInfo]))], []),
        ret(l_bufferedImageInfo)]).

