% Generated Code Do Not Modify

jclass('JcTagStrings', 'JObject', [], [f_DO_START_TAG = null], ['instance' = null], 'tags', class).

jmethod('JcTagStrings', s, jclinit, [],
    [nop,
        set(sf('JcTagStrings', 'instance'), new('JcTagStrings', []))]).

jmethod('JcTagStrings', s, jnew, [],
    [ret(alloc('JcTagStrings', jinit_JcTagStrings, [], false))]).

jmethod('JcTagStrings', i, jinit_JcTagStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DO_START_TAG), "doStartTag")]).

    
jmethod('JcTagStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTagStrings', 'instance'))]).

