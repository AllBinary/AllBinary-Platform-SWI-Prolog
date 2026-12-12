% Generated Code Do Not Modify

jclass('JcNormalJ2MEGameInputMapping', 'JcJ2MEGameInputMapping', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcNormalJ2MEGameInputMapping', s, jclinit, [],
    [nop,
        do(scall('JcJ2MEGameInputMapping', jclinit, []))]).

jmethod('JcNormalJ2MEGameInputMapping', s, jnew, [],
    [ret(alloc('JcNormalJ2MEGameInputMapping', jinit_JcNormalJ2MEGameInputMapping, [], false))]).

jmethod('JcNormalJ2MEGameInputMapping', i, jinit_JcNormalJ2MEGameInputMapping, [],
    [do(nv(this, 'JcJ2MEGameInputMapping', jinit_JcJ2MEGameInputMapping, []))]).

    
jmethod('JcNormalJ2MEGameInputMapping', i, jm_getDefault, [],
    [nop,
        ret(send(new('JcNormalJ2MEDefaultGameInputMapping', []), jm_getInputMapping, []))]).

