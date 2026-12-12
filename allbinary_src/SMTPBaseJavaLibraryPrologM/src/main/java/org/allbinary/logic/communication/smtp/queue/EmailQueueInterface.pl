% Generated Code Do Not Modify

jclass('JcEmailQueueInterface', 'JObject', [], [], [], 'org.allbinary.logic.communication.smtp.queue', interface).

jmethod('JcEmailQueueInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcEmailQueueInterface', i, jm_offer, [l_emailInterface],
    [abstract('JcEmailQueueInterface.offer')]).

    
jmethod('JcEmailQueueInterface', i, jm_remove, [],
    [abstract('JcEmailQueueInterface.remove')]).

