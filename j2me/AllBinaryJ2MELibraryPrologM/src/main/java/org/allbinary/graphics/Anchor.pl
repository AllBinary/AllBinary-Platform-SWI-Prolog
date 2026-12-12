% Generated Code Do Not Modify

jclass('JcAnchor', 'JObject', [], [], ['TOP_LEFT' = 0], 'org.allbinary.graphics', class).

jmethod('JcAnchor', s, jclinit, [],
    [nop,
        set(sf('JcAnchor', 'TOP_LEFT'), bin(i, and, sf('JcGraphics', 'TOP'), sf('JcGraphics', 'LEFT')))]).

jmethod('JcAnchor', s, jnew, [],
    [ret(alloc('JcAnchor', jinit_JcAnchor, [], false))]).

jmethod('JcAnchor', i, jinit_JcAnchor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

