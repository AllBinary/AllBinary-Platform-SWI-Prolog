% Generated Code Do Not Modify

jclass('JcSecondaryPlayerQueueFactory', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.media.audio', class).

jmethod('JcSecondaryPlayerQueueFactory', s, jclinit, [],
    [nop,
        set(sf('JcSecondaryPlayerQueueFactory', 'SINGLETON'), new('JcPlayerQueue', [4]))]).

jmethod('JcSecondaryPlayerQueueFactory', s, jnew, [],
    [ret(alloc('JcSecondaryPlayerQueueFactory', jinit_JcSecondaryPlayerQueueFactory, [], false))]).

jmethod('JcSecondaryPlayerQueueFactory', i, jinit_JcSecondaryPlayerQueueFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSecondaryPlayerQueueFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSecondaryPlayerQueueFactory', 'SINGLETON'))]).

