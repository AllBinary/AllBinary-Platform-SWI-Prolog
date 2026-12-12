% Generated Code Do Not Modify

jclass('JcBooleanFactory', 'JObject', [], [f_TRUE = null, f_FALSE = null, f_TRUE_STRING = null, f_FALSE_STRING = null, f_YES = null, f_NO = null], ['instance' = null], 'org.allbinary.logic.java.bool', class).

jmethod('JcBooleanFactory', s, jclinit, [],
    [nop,
        set(sf('JcBooleanFactory', 'instance'), new('JcBooleanFactory', []))]).

jmethod('JcBooleanFactory', s, jnew, [],
    [ret(alloc('JcBooleanFactory', jinit_JcBooleanFactory, [], false))]).

jmethod('JcBooleanFactory', i, jinit_JcBooleanFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TRUE), true),
        set(fld(this, f_FALSE), false),
        set(fld(this, f_TRUE_STRING), send(fld(this, f_TRUE), jm_toString, [])),
        set(fld(this, f_FALSE_STRING), send(fld(this, f_FALSE), jm_toString, [])),
        set(fld(this, f_YES), "yes"),
        set(fld(this, f_NO), "no")]).

    
jmethod('JcBooleanFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBooleanFactory', 'instance'))]).

    
jmethod('JcBooleanFactory', i, jm_toStringb, [l_bool],
    [nop,
        if(l_bool, [
            ret(fld(this, f_TRUE_STRING))], [
            ret(fld(this, f_FALSE_STRING))])]).

