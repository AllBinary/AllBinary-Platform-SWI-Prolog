% Generated Code Do Not Modify

jclass('JcBasicArrayListD', 'JcBasicArrayListS', [], [], [], 'org.allbinary.util', class).

jmethod('JcBasicArrayListD', s, jclinit, [],
    [nop,
        do(scall('JcBasicArrayListS', jclinit, []))]).

    
jmethod('JcBasicArrayListD', s, jnew, [],
    [ret(alloc('JcBasicArrayListD', jinit_JcBasicArrayListD, [], false))]).

jmethod('JcBasicArrayListD', i, jinit_JcBasicArrayListD, [],
    [nop,
        do(nv(this, 'JcBasicArrayListS', jinit_JcBasicArrayListS, [7]))]).

