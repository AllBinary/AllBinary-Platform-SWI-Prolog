% Generated Code Do Not Modify

jclass('JcComponent', 'JObject', [], [f_name = null], [], 'org.allbinary.logic.system.hardware.components', class).

jmethod('JcComponent', s, jclinit, [],
    [nop]).

    
jmethod('JcComponent', s, jnew, [l_componentName],
    [ret(alloc('JcComponent', jinit_JcComponent, [l_componentName], false))]).

jmethod('JcComponent', i, jinit_JcComponent, [l_componentName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_componentName)]).

    
jmethod('JcComponent', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

