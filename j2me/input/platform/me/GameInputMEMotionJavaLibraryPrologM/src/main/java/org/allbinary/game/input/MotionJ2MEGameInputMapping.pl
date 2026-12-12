% Generated Code Do Not Modify

jclass('JcMotionJ2MEGameInputMapping', 'JcJ2MEGameInputMapping', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcMotionJ2MEGameInputMapping', s, jclinit, [],
    [nop,
        do(scall('JcJ2MEGameInputMapping', jclinit, []))]).

jmethod('JcMotionJ2MEGameInputMapping', s, jnew, [],
    [ret(alloc('JcMotionJ2MEGameInputMapping', jinit_JcMotionJ2MEGameInputMapping, [], false))]).

jmethod('JcMotionJ2MEGameInputMapping', i, jinit_JcMotionJ2MEGameInputMapping, [],
    [do(nv(this, 'JcJ2MEGameInputMapping', jinit_JcJ2MEGameInputMapping, []))]).

    
jmethod('JcMotionJ2MEGameInputMapping', i, jm_getDefault, [],
    [nop,
        ret(send(new('JcMotionJ2MEDefaultGameInputMapping', []), jm_getInputMapping, []))]).

