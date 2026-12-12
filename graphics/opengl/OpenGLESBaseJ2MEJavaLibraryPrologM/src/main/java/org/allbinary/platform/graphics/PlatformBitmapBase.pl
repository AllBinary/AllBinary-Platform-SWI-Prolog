% Generated Code Do Not Modify

jclass('JcPlatformBitmapBase', 'JObject', [], [], [], 'org.allbinary.platform.graphics', class).

jmethod('JcPlatformBitmapBase', s, jclinit, [],
    [nop]).

jmethod('JcPlatformBitmapBase', s, jnew, [],
    [ret(alloc('JcPlatformBitmapBase', jinit_JcPlatformBitmapBase, [], false))]).

jmethod('JcPlatformBitmapBase', i, jinit_JcPlatformBitmapBase, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPlatformBitmapBase', i, jm_getImage, [],
    [nop,
        ret(sf('JcNullImage', 'NULL_IMAGE'))]).

