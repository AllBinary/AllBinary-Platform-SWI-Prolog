% Generated Code Do Not Modify

jclass('JcABHashtable', 'JcHashtable', [], [], [], 'org.allbinary.util', class).

jmethod('JcABHashtable', s, jclinit, [],
    [nop,
        do(scall('JcHashtable', jclinit, []))]).

    
jmethod('JcABHashtable', s, jnew, [l_initialCapacity],
    [ret(alloc('JcABHashtable', jinit_JcABHashtable, [l_initialCapacity], false))]).

jmethod('JcABHashtable', i, jinit_JcABHashtable, [l_initialCapacity],
    [nop,
        do(nv(this, 'JcHashtable', jinit_JcHashtable, [l_initialCapacity]))]).

    
jmethod('JcABHashtable', s, jnew, [],
    [ret(alloc('JcABHashtable', jinit_JcABHashtable, [], false))]).

jmethod('JcABHashtable', i, jinit_JcABHashtable, [],
    [nop,
        do(nv(this, 'JcHashtable', jinit_JcHashtable, []))]).

