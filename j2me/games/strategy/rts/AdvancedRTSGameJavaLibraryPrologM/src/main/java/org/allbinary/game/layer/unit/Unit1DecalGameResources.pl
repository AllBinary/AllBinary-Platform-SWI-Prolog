% Generated Code Do Not Modify

jclass('JcUnit1DecalGameResources', 'JcBasicGameResources', [], [], ['instance' = null], 'org.allbinary.game.layer.unit', class).

jmethod('JcUnit1DecalGameResources', s, jclinit, [],
    [nop,
        do(scall('JcBasicGameResources', jclinit, [])),
        set(sf('JcUnit1DecalGameResources', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcUnit1DecalGameResources', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcUnit1DecalGameResources', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcUnit1DecalGameResources', 'instance'), new('JcUnit1DecalGameResources', []))], []),
        ret(sf('JcUnit1DecalGameResources', 'instance'))]).

    
jmethod('JcUnit1DecalGameResources', s, jnew, [],
    [ret(alloc('JcUnit1DecalGameResources', jinit_JcUnit1DecalGameResources, [], false))]).

jmethod('JcUnit1DecalGameResources', i, jinit_JcUnit1DecalGameResources, [],
    [nop,
        do(nv(this, 'JcBasicGameResources', jinit_JcBasicGameResources, [])),
        local(l_ROOT, "/unit_decal"),
        local(l_SMALL, "_20_by_20.png"),
        local(l_MEDIUM, l_SMALL),
        local(l_SIZE_FOUR, l_SMALL),
        local(l_SIZE_FIVE, l_SMALL),
        local(l_SIZE_SIX, l_SMALL),
        local(l_SIZE, arr([l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX])),
        do(sup(this, 'JcBasicGameResources', jm_init, [l_ROOT, l_SIZE]))]).

    
jmethod('JcUnit1DecalGameResources', i, jm_append, [l_ROOT, l_sizeString],
    [nop,
        do(sup(this, 'JcBasicGameResources', jm_append, [l_ROOT, l_sizeString]))]).

    
jmethod('JcUnit1DecalGameResources', i, jm_getString, [],
    [nop,
        if(scall('JcAndroidUtil', jm_isAndroid, []), [
            ret(send(scall('JcGameGraphicsResourceUtil', jm_getInstance, []), jm_getStringForFeature, [fld(scall('JcGraphicsFeatureFactory', jm_getInstance, []), f_SPRITE_QUARTER_ROTATION_GRAPHICS)]))], [
            ret(sup(this, 'JcBasicGameResources', jm_getString, []))])]).

