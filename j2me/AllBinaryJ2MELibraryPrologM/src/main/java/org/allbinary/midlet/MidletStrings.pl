% Generated Code Do Not Modify

jclass('JcMidletStrings', 'JObject', [], [f_COMMAND_ACTION = null], ['instance' = null], 'org.allbinary.midlet', class).

jmethod('JcMidletStrings', s, jclinit, [],
    [nop,
        set(sf('JcMidletStrings', 'instance'), new('JcMidletStrings', []))]).

jmethod('JcMidletStrings', s, jnew, [],
    [ret(alloc('JcMidletStrings', jinit_JcMidletStrings, [], false))]).

jmethod('JcMidletStrings', i, jinit_JcMidletStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_COMMAND_ACTION), "commandAction")]).

    
jmethod('JcMidletStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMidletStrings', 'instance'))]).

