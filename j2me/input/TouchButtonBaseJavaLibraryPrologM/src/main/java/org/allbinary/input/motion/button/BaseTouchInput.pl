% Generated Code Do Not Modify

jclass('JcBaseTouchInput', 'JObject', [], [f_commonStrings = null, f_basicArrayListUtil = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcBaseTouchInput', s, jclinit, [],
    [nop]).

    
jmethod('JcBaseTouchInput', s, jnew, [],
    [ret(alloc('JcBaseTouchInput', jinit_JcBaseTouchInput, [], false))]).

jmethod('JcBaseTouchInput', i, jinit_JcBaseTouchInput, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, []))]).

    
jmethod('JcBaseTouchInput', i, jm_getList, [],
    [nop,
        ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))]).

    
jmethod('JcBaseTouchInput', i, jm_toString, [],
    [nop,
        ret(send(send(this, jm_getClass, []), jm_getName, []))]).

