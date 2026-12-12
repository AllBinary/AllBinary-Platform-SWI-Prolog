% Generated Code Do Not Modify

jclass('JcPlatformTextureBaseFactory', 'JObject', [], [f_commonStrings = null], ['NULL_PLATFORM_TEXTURE_BASE_FACTORY' = null], 'org.allbinary.platform.opengles', class).

jmethod('JcPlatformTextureBaseFactory', s, jclinit, [],
    [nop,
        set(sf('JcPlatformTextureBaseFactory', 'NULL_PLATFORM_TEXTURE_BASE_FACTORY'), new('JcPlatformTextureBaseFactory', []))]).

jmethod('JcPlatformTextureBaseFactory', s, jnew, [],
    [ret(alloc('JcPlatformTextureBaseFactory', jinit_JcPlatformTextureBaseFactory, [], false))]).

jmethod('JcPlatformTextureBaseFactory', i, jinit_JcPlatformTextureBaseFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcPlatformTextureBaseFactory', i, jm_load, [l_gl, l_target, l_level, l_image, l_border, l_flip],
    [nop]).

