% Generated Code Do Not Modify

jclass('JcAbDataInputStream', 'JcDataInputStream', [], [], [], 'org.allbinary.logic.io', class).

jmethod('JcAbDataInputStream', s, jclinit, [],
    [nop,
        do(scall('JcDataInputStream', jclinit, []))]).

    
jmethod('JcAbDataInputStream', s, jnew, [l_out],
    [ret(alloc('JcAbDataInputStream', jinit_JcAbDataInputStream, [l_out], false))]).

jmethod('JcAbDataInputStream', i, jinit_JcAbDataInputStream, [l_out],
    [nop,
        do(nv(this, 'JcDataInputStream', jinit_JcDataInputStream, [l_out]))]).

