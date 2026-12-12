% Generated Code Do Not Modify

jclass('JcEventStrings', 'JObject', [], [f_PERFORMANCE_MESSAGE = null, f_TOTAL_LISTENERS = null, f_LISTENER_LABEL = null, f_FIRE_EVENT = null], ['instance' = null], 'org.allbinary.logic.util.event', class).

jmethod('JcEventStrings', s, jclinit, [],
    [nop,
        set(sf('JcEventStrings', 'instance'), new('JcEventStrings', []))]).

jmethod('JcEventStrings', s, jnew, [],
    [ret(alloc('JcEventStrings', jinit_JcEventStrings, [], false))]).

jmethod('JcEventStrings', i, jinit_JcEventStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PERFORMANCE_MESSAGE), "Use Custom onEvent Methods for needed optimization"),
        set(fld(this, f_TOTAL_LISTENERS), "Total Listeners: "),
        set(fld(this, f_LISTENER_LABEL), " Listener: "),
        set(fld(this, f_FIRE_EVENT), "fireEvent")]).

    
jmethod('JcEventStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcEventStrings', 'instance'))]).

