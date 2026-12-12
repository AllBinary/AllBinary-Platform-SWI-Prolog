% Generated Code Do Not Modify

jclass('JcPrimaryPlayerQueueFactory', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.media.audio', class).

jmethod('JcPrimaryPlayerQueueFactory', s, jclinit, [],
    [nop,
        set(sf('JcPrimaryPlayerQueueFactory', 'SINGLETON'), new('JcPlayerQueue', [4]))]).

jmethod('JcPrimaryPlayerQueueFactory', s, jnew, [],
    [ret(alloc('JcPrimaryPlayerQueueFactory', jinit_JcPrimaryPlayerQueueFactory, [], false))]).

jmethod('JcPrimaryPlayerQueueFactory', i, jinit_JcPrimaryPlayerQueueFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPrimaryPlayerQueueFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPrimaryPlayerQueueFactory', 'SINGLETON'))]).

