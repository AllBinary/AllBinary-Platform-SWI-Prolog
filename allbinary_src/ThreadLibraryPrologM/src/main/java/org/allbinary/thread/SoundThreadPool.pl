% Generated Code Do Not Modify

jclass('JcSoundThreadPool', 'JObject', [], [], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcSoundThreadPool', s, jclinit, [],
    [nop,
        set(sf('JcSoundThreadPool', 'instance'), new('JcThreadPool', ["Sound", 1, sf('JcThreadPool', 'NORMAL_PRIORITY')]))]).

jmethod('JcSoundThreadPool', s, jnew, [],
    [ret(alloc('JcSoundThreadPool', jinit_JcSoundThreadPool, [], false))]).

jmethod('JcSoundThreadPool', i, jinit_JcSoundThreadPool, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSoundThreadPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSoundThreadPool', 'instance'))]).

