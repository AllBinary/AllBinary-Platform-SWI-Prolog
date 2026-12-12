% Generated Code Do Not Modify

jclass('JcScreenCaptureNoneFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics', class).

jmethod('JcScreenCaptureNoneFactory', s, jclinit, [],
    [nop,
        set(sf('JcScreenCaptureNoneFactory', 'instance'), new('JcScreenCapture', []))]).

jmethod('JcScreenCaptureNoneFactory', s, jnew, [],
    [ret(alloc('JcScreenCaptureNoneFactory', jinit_JcScreenCaptureNoneFactory, [], false))]).

jmethod('JcScreenCaptureNoneFactory', i, jinit_JcScreenCaptureNoneFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcScreenCaptureNoneFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScreenCaptureNoneFactory', 'instance'))]).

