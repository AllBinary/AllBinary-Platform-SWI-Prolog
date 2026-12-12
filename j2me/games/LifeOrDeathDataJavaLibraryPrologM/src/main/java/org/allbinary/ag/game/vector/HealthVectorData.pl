% Generated Code Do Not Modify

jclass('JcHealthVectorData', 'JObject', [], [], ['points' = null], 'org.allbinary.ag.game.vector', class).

jmethod('JcHealthVectorData', s, jclinit, [],
    [nop,
        set(sf('JcHealthVectorData', 'points'), arr([arr([arr([2, 1]), arr([3, 2]), arr([3, 2]), arr([4, 1]), arr([4, 1]), arr([5, 1]), arr([5, 1]), arr([6, 2]), arr([6, 2]), arr([6, 3]), arr([6, 3]), arr([3, 6]), arr([3, 6]), arr([0, 3]), arr([0, 3]), arr([0, 2]), arr([0, 2]), arr([1, 1]), arr([1, 1]), arr([2, 1]), arr([1000, 1000])])]))]).

jmethod('JcHealthVectorData', s, jnew, [],
    [ret(alloc('JcHealthVectorData', jinit_JcHealthVectorData, [], false))]).

jmethod('JcHealthVectorData', i, jinit_JcHealthVectorData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

