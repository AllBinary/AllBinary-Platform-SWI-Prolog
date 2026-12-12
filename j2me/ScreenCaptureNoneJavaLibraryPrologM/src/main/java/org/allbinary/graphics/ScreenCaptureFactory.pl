% Generated Code Do Not Modify

jclass('JcScreenCaptureFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics', class).

jmethod('JcScreenCaptureFactory', s, jclinit, [],
    [nop,
        set(sf('JcScreenCaptureFactory', 'instance'), scall('JcScreenCaptureNoneFactory', jm_getInstance, []))]).

jmethod('JcScreenCaptureFactory', s, jnew, [],
    [ret(alloc('JcScreenCaptureFactory', jinit_JcScreenCaptureFactory, [], false))]).

jmethod('JcScreenCaptureFactory', i, jinit_JcScreenCaptureFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcScreenCaptureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScreenCaptureFactory', 'instance'))]).

