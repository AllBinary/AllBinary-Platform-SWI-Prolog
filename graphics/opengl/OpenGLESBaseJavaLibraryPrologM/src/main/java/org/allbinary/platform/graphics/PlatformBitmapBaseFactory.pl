% Generated Code Do Not Modify

jclass('JcPlatformBitmapBaseFactory', 'JObject', [], [], ['NULL_PLATFORM_BITMAP_BASE_FACTORY' = null], 'org.allbinary.platform.graphics', class).

jmethod('JcPlatformBitmapBaseFactory', s, jclinit, [],
    [nop,
        set(sf('JcPlatformBitmapBaseFactory', 'NULL_PLATFORM_BITMAP_BASE_FACTORY'), new('JcPlatformBitmapBaseFactory', []))]).

jmethod('JcPlatformBitmapBaseFactory', s, jnew, [],
    [ret(alloc('JcPlatformBitmapBaseFactory', jinit_JcPlatformBitmapBaseFactory, [], false))]).

jmethod('JcPlatformBitmapBaseFactory', i, jinit_JcPlatformBitmapBaseFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPlatformBitmapBaseFactory', i, jm_createBitmap, [l_image],
    [nop,
        ret(sf('JcPlatformBitmapBase', 'NULL_PLATFORM_BITMAP_BASE'))]).

