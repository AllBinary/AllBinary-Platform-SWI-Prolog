% Generated Code Do Not Modify

jclass('JcShakeEventFactory', 'JObject', [], [f_MICRO = null, f_SMALL = null, f_MEDIUM = null, f_LARGE = null], ['instance' = null], 'org.allbinary.animation.transition.shake', class).

jmethod('JcShakeEventFactory', s, jclinit, [],
    [nop,
        set(sf('JcShakeEventFactory', 'instance'), new('JcShakeEventFactory', []))]).

jmethod('JcShakeEventFactory', s, jnew, [],
    [ret(alloc('JcShakeEventFactory', jinit_JcShakeEventFactory, [], false))]).

jmethod('JcShakeEventFactory', i, jinit_JcShakeEventFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MICRO), new('JcShakeEvent', [])),
        set(fld(this, f_SMALL), new('JcShakeEvent', [])),
        set(fld(this, f_MEDIUM), new('JcShakeEvent', [])),
        set(fld(this, f_LARGE), new('JcShakeEvent', []))]).

    
jmethod('JcShakeEventFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcShakeEventFactory', 'instance'))]).

    
jmethod('JcShakeEventFactory', i, jm_init, [],
    [nop]).

