% Generated Code Do Not Modify

jclass('JcTestInputExample', 'JObject', ['JcTestInputInterface'], [f_testValue = 0], [], 'org.allbinary.game.input', class).

jmethod('JcTestInputExample', s, jclinit, [],
    [nop]).

jmethod('JcTestInputExample', s, jnew, [],
    [ret(alloc('JcTestInputExample', jinit_JcTestInputExample, [], false))]).

jmethod('JcTestInputExample', i, jinit_JcTestInputExample, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTestInputExample', i, jm_up, [],
    [nop]).

    
jmethod('JcTestInputExample', i, jm_down, [],
    [nop]).

    
jmethod('JcTestInputExample', i, jm_left, [],
    [nop,
        do(pre(fld(this, f_testValue), i, 1))]).

    
jmethod('JcTestInputExample', i, jm_right, [],
    [nop,
        do(pre(fld(this, f_testValue), i, -1))]).

    
jmethod('JcTestInputExample', i, jm_strafeLeft, [],
    [nop]).

    
jmethod('JcTestInputExample', i, jm_strafeRight, [],
    [nop]).

    
jmethod('JcTestInputExample', i, jm_paint, [l_graphics],
    [nop]).

    
jmethod('JcTestInputExample', i, jm_paintThreed, [l_graphics],
    [nop]).

