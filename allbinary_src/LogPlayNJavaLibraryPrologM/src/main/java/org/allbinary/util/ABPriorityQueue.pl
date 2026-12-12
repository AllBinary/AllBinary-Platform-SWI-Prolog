% Generated Code Do Not Modify

jclass('JcABPriorityQueue', 'JcPriorityQueue', [], [], [], 'org.allbinary.util', class).

jmethod('JcABPriorityQueue', s, jclinit, [],
    [nop,
        do(scall('JcPriorityQueue', jclinit, []))]).

jmethod('JcABPriorityQueue', s, jnew, [],
    [ret(alloc('JcABPriorityQueue', jinit_JcABPriorityQueue, [], false))]).

jmethod('JcABPriorityQueue', i, jinit_JcABPriorityQueue, [],
    [do(nv(this, 'JcPriorityQueue', jinit_JcPriorityQueue, []))]).

