% Generated Code Do Not Modify

jclass('JcInputFeature', 'JcFeature', [], [], [], 'org.allbinary.game.configuration.feature', class).

jmethod('JcInputFeature', s, jclinit, [],
    [nop,
        do(scall('JcFeature', jclinit, []))]).

    
jmethod('JcInputFeature', s, jnew, [l_name],
    [ret(alloc('JcInputFeature', jinit_JcInputFeature, [l_name], false))]).

jmethod('JcInputFeature', i, jinit_JcInputFeature, [l_name],
    [nop,
        do(nv(this, 'JcFeature', jinit_JcFeature, [l_name]))]).

