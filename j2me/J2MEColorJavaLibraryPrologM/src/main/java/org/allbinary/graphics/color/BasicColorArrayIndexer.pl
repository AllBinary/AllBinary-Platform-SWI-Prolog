% Generated Code Do Not Modify

jclass('JcBasicColorArrayIndexer', 'JObject', [], [f_basicColorArray = null, f_circularIndexUtil = null], [], 'org.allbinary.graphics.color', class).

jmethod('JcBasicColorArrayIndexer', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicColorArrayIndexer', s, jnew, [l_basicColorArray],
    [ret(alloc('JcBasicColorArrayIndexer', jinit_JcBasicColorArrayIndexer, [l_basicColorArray], false))]).

jmethod('JcBasicColorArrayIndexer', i, jinit_JcBasicColorArrayIndexer, [l_basicColorArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicColorArray), l_basicColorArray),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [alen(fld(this, f_basicColorArray))]))]).

    
jmethod('JcBasicColorArrayIndexer', i, jm_next, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_next, []))]).

    
jmethod('JcBasicColorArrayIndexer', i, jm_get, [],
    [nop,
        ret(idx(fld(this, f_basicColorArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])))]).

    
jmethod('JcBasicColorArrayIndexer', i, jm_getBasicColorArray, [],
    [nop,
        ret(fld(this, f_basicColorArray))]).

