% Generated Code Do Not Modify

jclass('JcColorChangeEvent', 'JcAllBinaryEventObject', [], [f_basicColor = null], [], 'org.allbinary.graphics.color', class).

jmethod('JcColorChangeEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcColorChangeEvent', s, jnew, [l_anyType],
    [ret(alloc('JcColorChangeEvent', jinit_JcColorChangeEvent, [l_anyType], false))]).

jmethod('JcColorChangeEvent', i, jinit_JcColorChangeEvent, [l_anyType],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE))]).

    
jmethod('JcColorChangeEvent', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcColorChangeEvent', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

