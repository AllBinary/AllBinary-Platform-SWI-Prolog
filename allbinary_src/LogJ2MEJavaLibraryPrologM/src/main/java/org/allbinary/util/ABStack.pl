% Generated Code Do Not Modify

jclass('JcABStack', 'JcStack', [], [], [], 'org.allbinary.util', class).

jmethod('JcABStack', s, jclinit, [],
    [nop,
        do(scall('JcStack', jclinit, []))]).

jmethod('JcABStack', s, jnew, [],
    [ret(alloc('JcABStack', jinit_JcABStack, [], false))]).

jmethod('JcABStack', i, jinit_JcABStack, [],
    [do(nv(this, 'JcStack', jinit_JcStack, []))]).

