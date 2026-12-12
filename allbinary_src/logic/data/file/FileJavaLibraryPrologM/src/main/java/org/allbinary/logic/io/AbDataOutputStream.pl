% Generated Code Do Not Modify

jclass('JcAbDataOutputStream', 'JcDataOutputStream', [], [], [], 'org.allbinary.logic.io', class).

jmethod('JcAbDataOutputStream', s, jclinit, [],
    [nop,
        do(scall('JcDataOutputStream', jclinit, []))]).

    
jmethod('JcAbDataOutputStream', s, jnew, [l_out],
    [ret(alloc('JcAbDataOutputStream', jinit_JcAbDataOutputStream, [l_out], false))]).

jmethod('JcAbDataOutputStream', i, jinit_JcAbDataOutputStream, [l_out],
    [nop,
        do(nv(this, 'JcDataOutputStream', jinit_JcDataOutputStream, [l_out]))]).

