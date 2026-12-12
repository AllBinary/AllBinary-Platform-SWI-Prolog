% Generated Code Do Not Modify

jclass('JcEmailQueueFactory', 'JObject', [], [], ['emailQueueInterface' = null], 'org.allbinary.logic.communication.smtp.queue', class).

jmethod('JcEmailQueueFactory', s, jclinit, [],
    [nop,
        set(sf('JcEmailQueueFactory', 'emailQueueInterface'), scall('JcBasicEmailQueue', jm_getInstance, []))]).

    
jmethod('JcEmailQueueFactory', s, jnew, [],
    [ret(alloc('JcEmailQueueFactory', jinit_JcEmailQueueFactory, [], false))]).

jmethod('JcEmailQueueFactory', i, jinit_JcEmailQueueFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcEmailQueueFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcEmailQueueFactory', 'emailQueueInterface'))]).

