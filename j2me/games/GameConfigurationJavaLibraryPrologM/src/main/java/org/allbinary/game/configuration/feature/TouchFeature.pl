% Generated Code Do Not Modify

jclass('JcTouchFeature', 'JcFeature', [], [], [], 'org.allbinary.game.configuration.feature', class).

jmethod('JcTouchFeature', s, jclinit, [],
    [nop,
        do(scall('JcFeature', jclinit, []))]).

    
jmethod('JcTouchFeature', s, jnew, [l_name],
    [ret(alloc('JcTouchFeature', jinit_JcTouchFeature, [l_name], false))]).

jmethod('JcTouchFeature', i, jinit_JcTouchFeature, [l_name],
    [nop,
        do(nv(this, 'JcFeature', jinit_JcFeature, [l_name]))]).

