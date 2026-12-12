% Generated Code Do Not Modify

jclass('JcGameFeature', 'JcFeature', [], [], [], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGameFeature', s, jclinit, [],
    [nop,
        do(scall('JcFeature', jclinit, []))]).

    
jmethod('JcGameFeature', s, jnew, [l_name],
    [ret(alloc('JcGameFeature', jinit_JcGameFeature, [l_name], false))]).

jmethod('JcGameFeature', i, jinit_JcGameFeature, [l_name],
    [nop,
        do(nv(this, 'JcFeature', jinit_JcFeature, [l_name]))]).

