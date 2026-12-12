% Generated Code Do Not Modify

jclass('JcNullJ2SEControl', 'JcControl', [], [], [], 'org.allbinary.media.audio', class).

jmethod('JcNullJ2SEControl', s, jclinit, [],
    [nop,
        do(scall('JcControl', jclinit, []))]).

    
jmethod('JcNullJ2SEControl', s, jnew, [l_type],
    [ret(alloc('JcNullJ2SEControl', jinit_JcNullJ2SEControl, [l_type], false))]).

jmethod('JcNullJ2SEControl', i, jinit_JcNullJ2SEControl, [l_type],
    [nop,
        do(nv(this, 'JcControl', jinit_JcControl, [l_type]))]).

