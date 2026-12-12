% Generated Code Do Not Modify

jclass('JcTrackingEventFactory', 'JObject', ['JcAllBinaryEventObjectFactoryInterface'], [], [], 'org.allbinary.game.tracking', class).

jmethod('JcTrackingEventFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcTrackingEventFactory', s, jnew, [],
    [ret(alloc('JcTrackingEventFactory', jinit_JcTrackingEventFactory, [], false))]).

jmethod('JcTrackingEventFactory', i, jinit_JcTrackingEventFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTrackingEventFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcTrackingEvent', [scall('JcTrackingEventHandler', jm_getInstance, [])]))]).

