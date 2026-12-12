% Generated Code Do Not Modify

jclass('JcProcessingFrameIndexFactory', 'JObject', [], [], ['currentFrame' = 0], 'org.allbinary.input.media.image.capture', class).

jmethod('JcProcessingFrameIndexFactory', s, jclinit, [],
    [nop,
        set(sf('JcProcessingFrameIndexFactory', 'currentFrame'), 0)]).

    
jmethod('JcProcessingFrameIndexFactory', s, jnew, [],
    [ret(alloc('JcProcessingFrameIndexFactory', jinit_JcProcessingFrameIndexFactory, [], false))]).

jmethod('JcProcessingFrameIndexFactory', i, jinit_JcProcessingFrameIndexFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcProcessingFrameIndexFactory', s, jm_next, [],
    [nop,
        ret(post(sf('JcProcessingFrameIndexFactory', 'currentFrame'), l, 1))]).

