% Generated Code Do Not Modify

jclass('JcABCharacter', 'JObject', [], [], [], 'org.allbinary.util', class).

jmethod('JcABCharacter', s, jclinit, [],
    [nop]).

jmethod('JcABCharacter', s, jnew, [],
    [ret(alloc('JcABCharacter', jinit_JcABCharacter, [], false))]).

jmethod('JcABCharacter', i, jinit_JcABCharacter, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcABCharacter', s, jm_toString, [l_ch],
    [nop,
        ret(chs(l_ch))]).

