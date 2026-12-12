% Generated Code Do Not Modify

jclass('JcABHashSet', 'JcHashSet', [], [], [], 'org.allbinary.util', class).

jmethod('JcABHashSet', s, jclinit, [],
    [nop,
        do(scall('JcHashSet', jclinit, []))]).

jmethod('JcABHashSet', s, jnew, [],
    [ret(alloc('JcABHashSet', jinit_JcABHashSet, [], false))]).

jmethod('JcABHashSet', i, jinit_JcABHashSet, [],
    [do(nv(this, 'JcHashSet', jinit_JcHashSet, []))]).

