% Generated Code Do Not Modify

jclass('JcFeatureResourceInitializationUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.game.resource', class).

jmethod('JcFeatureResourceInitializationUtil', s, jclinit, [],
    [nop,
        set(sf('JcFeatureResourceInitializationUtil', 'instance'), new('JcFeatureResourceInitializationUtil', []))]).

jmethod('JcFeatureResourceInitializationUtil', s, jnew, [],
    [ret(alloc('JcFeatureResourceInitializationUtil', jinit_JcFeatureResourceInitializationUtil, [], false))]).

jmethod('JcFeatureResourceInitializationUtil', i, jinit_JcFeatureResourceInitializationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcFeatureResourceInitializationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFeatureResourceInitializationUtil', 'instance'))]).

    
jmethod('JcFeatureResourceInitializationUtil', i, jm_init, [l_level],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_INIT)])),
        local(l_featuredResourceFactory, scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, [])),
        do(send(l_featuredResourceFactory, jm_init, [l_level])),
        do(send(scall('JcFeaturedResourceRelativeRelationshipFactory', jm_getInstance, []), jm_init, [l_level]))]).

