% Generated Code Do Not Modify

jclass('JcGraphicsFeature', 'JcFeature', [], [], [], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGraphicsFeature', s, jclinit, [],
    [nop,
        do(scall('JcFeature', jclinit, []))]).

    
jmethod('JcGraphicsFeature', s, jnew, [l_name],
    [ret(alloc('JcGraphicsFeature', jinit_JcGraphicsFeature, [l_name], false))]).

jmethod('JcGraphicsFeature', i, jinit_JcGraphicsFeature, [l_name],
    [nop,
        do(nv(this, 'JcFeature', jinit_JcFeature, [l_name]))]).

