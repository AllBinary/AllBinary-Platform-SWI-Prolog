% Generated Code Do Not Modify

jclass('JcCustomItemUtil', 'JObject', [], [f_CUSTOM_ITEM_ARRAY = null], ['instance' = null], 'org.allbinary.graphics.form.item', class).

jmethod('JcCustomItemUtil', s, jclinit, [],
    [nop,
        set(sf('JcCustomItemUtil', 'instance'), new('JcCustomItemUtil', []))]).

jmethod('JcCustomItemUtil', s, jnew, [],
    [ret(alloc('JcCustomItemUtil', jinit_JcCustomItemUtil, [], false))]).

jmethod('JcCustomItemUtil', i, jinit_JcCustomItemUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_CUSTOM_ITEM_ARRAY), newarr([0], null))]).

    
jmethod('JcCustomItemUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCustomItemUtil', 'instance'))]).

