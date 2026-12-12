% Generated Code Do Not Modify

jclass('JcNullImage', 'JObject', [], [], ['NULL_IMAGE_ARRAY' = null, 'NULL_IMAGE' = null], 'javax.microedition.lcdui', class).

jmethod('JcNullImage', s, jclinit, [],
    [nop,
        set(sf('JcNullImage', 'NULL_IMAGE_ARRAY'), newarr([0], null)),
        set(sf('JcNullImage', 'NULL_IMAGE'), new('JcImage', []))]).

jmethod('JcNullImage', s, jnew, [],
    [ret(alloc('JcNullImage', jinit_JcNullImage, [], false))]).

jmethod('JcNullImage', i, jinit_JcNullImage, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

