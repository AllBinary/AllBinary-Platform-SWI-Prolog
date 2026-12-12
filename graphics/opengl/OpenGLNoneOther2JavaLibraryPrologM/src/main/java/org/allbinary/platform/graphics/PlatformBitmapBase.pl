% Generated Code Do Not Modify

jclass('JcPlatformBitmapBase', 'JObject', [], [f_alpha = 0, f_basicColor = null], ['NULL_PLATFORM_BITMAP_BASE' = null], 'org.allbinary.platform.graphics', class).

jmethod('JcPlatformBitmapBase', s, jclinit, [],
    [nop,
        set(sf('JcPlatformBitmapBase', 'NULL_PLATFORM_BITMAP_BASE'), new('JcPlatformBitmapBase', []))]).

jmethod('JcPlatformBitmapBase', s, jnew, [],
    [ret(alloc('JcPlatformBitmapBase', jinit_JcPlatformBitmapBase, [], false))]).

jmethod('JcPlatformBitmapBase', i, jinit_JcPlatformBitmapBase, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_alpha), 255),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_NULL_COLOR))]).

    
jmethod('JcPlatformBitmapBase', i, jm_getWidth, [],
    [nop,
        ret(0)]).

    
jmethod('JcPlatformBitmapBase', i, jm_getHeight, [],
    [nop,
        ret(0)]).

    
jmethod('JcPlatformBitmapBase', i, jm_getImage, [],
    [nop,
        ret(sf('JcNullImage', 'NULL_IMAGE'))]).

