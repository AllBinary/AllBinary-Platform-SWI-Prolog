% Generated Code Do Not Modify

jclass('JcABVector', 'JcVector', [], [], [], 'org.allbinary.util', class).

jmethod('JcABVector', s, jclinit, [],
    [nop,
        do(scall('JcVector', jclinit, []))]).

jmethod('JcABVector', s, jnew, [],
    [ret(alloc('JcABVector', jinit_JcABVector, [], false))]).

jmethod('JcABVector', i, jinit_JcABVector, [],
    [do(nv(this, 'JcVector', jinit_JcVector, []))]).

