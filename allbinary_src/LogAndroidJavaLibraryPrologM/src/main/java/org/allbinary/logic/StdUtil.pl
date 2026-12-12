% Generated Code Do Not Modify

jclass('JcStdUtil', 'JObject', [], [f_EMPTY_VECTOR = null, f_NULL_TABLE = null, f_NULL_MAP = null], ['instance' = null], 'org.allbinary.logic', class).

jmethod('JcStdUtil', s, jclinit, [],
    [nop,
        set(sf('JcStdUtil', 'instance'), new('JcStdUtil', []))]).

jmethod('JcStdUtil', s, jnew, [],
    [ret(alloc('JcStdUtil', jinit_JcStdUtil, [], false))]).

jmethod('JcStdUtil', i, jinit_JcStdUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EMPTY_VECTOR), send(this, jm_createVector, [])),
        set(fld(this, f_NULL_TABLE), send(this, jm_createHashtable, [])),
        set(fld(this, f_NULL_MAP), send(this, jm_createHashMap, []))]).

    
jmethod('JcStdUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStdUtil', 'instance'))]).

    
jmethod('JcStdUtil', i, jm_createStack, [],
    [nop,
        ret(new('JcABStack', []))]).

    
jmethod('JcStdUtil', i, jm_createVector, [],
    [nop,
        ret(new('JcABVector', []))]).

    
jmethod('JcStdUtil', i, jm_createHashtable, [],
    [nop,
        ret(new('JcABHashtable', []))]).

    
jmethod('JcStdUtil', i, jm_createHashMap, [],
    [nop,
        ret(new('JcABHashMap', []))]).

