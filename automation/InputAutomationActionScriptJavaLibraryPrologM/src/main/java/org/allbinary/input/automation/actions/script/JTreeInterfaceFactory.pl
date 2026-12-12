% Generated Code Do Not Modify

jclass('JcJTreeInterfaceFactory', 'JObject', [], [f_jTreeInterface = null], ['instance' = null], 'org.allbinary.input.automation.actions.script', class).

jmethod('JcJTreeInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcJTreeInterfaceFactory', 'instance'), new('JcJTreeInterfaceFactory', []))]).

jmethod('JcJTreeInterfaceFactory', s, jnew, [],
    [ret(alloc('JcJTreeInterfaceFactory', jinit_JcJTreeInterfaceFactory, [], false))]).

jmethod('JcJTreeInterfaceFactory', i, jinit_JcJTreeInterfaceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcJTreeInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcJTreeInterfaceFactory', 'instance'))]).

    
jmethod('JcJTreeInterfaceFactory', i, jm_set, [l_jTreeInterface],
    [nop,
        set(fld(this, f_jTreeInterface), l_jTreeInterface)]).

    
jmethod('JcJTreeInterfaceFactory', i, jm_getJTreeInterface, [],
    [nop,
        ret(fld(this, f_jTreeInterface))]).

