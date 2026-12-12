% Generated Code Do Not Modify

jclass('JcVisitor', 'JObject', ['JcVisitorInterface'], [f_nullUtil = null], ['instance' = null], 'org.allbinary.logic.util.visitor', class).

jmethod('JcVisitor', s, jclinit, [],
    [nop,
        set(sf('JcVisitor', 'instance'), new('JcVisitor', []))]).

jmethod('JcVisitor', s, jnew, [],
    [ret(alloc('JcVisitor', jinit_JcVisitor, [], false))]).

jmethod('JcVisitor', i, jinit_JcVisitor, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_nullUtil), scall('JcNullUtil', jm_getInstance, []))]).

    
jmethod('JcVisitor', i, jm_visit, [l_anyType],
    [nop,
        ret(fld(fld(this, f_nullUtil), f_NULL_OBJECT))]).

    
jmethod('JcVisitor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVisitor', 'instance'))]).

