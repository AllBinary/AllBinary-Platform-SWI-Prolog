% Generated Code Do Not Modify

jclass('JcABHashMap', 'JcHashMap', [], [], [], 'org.allbinary.util', class).

jmethod('JcABHashMap', s, jclinit, [],
    [nop,
        do(scall('JcHashMap', jclinit, []))]).

jmethod('JcABHashMap', s, jnew, [],
    [ret(alloc('JcABHashMap', jinit_JcABHashMap, [], false))]).

jmethod('JcABHashMap', i, jinit_JcABHashMap, [],
    [do(nv(this, 'JcHashMap', jinit_JcHashMap, []))]).

