% Generated Code Do Not Modify

jclass('JcUnit2DecalGameResources', 'JcBasicGameResources', [], [], ['instance' = null], 'org.allbinary.game.layer.unit', class).

jmethod('JcUnit2DecalGameResources', s, jclinit, [],
    [nop,
        do(scall('JcBasicGameResources', jclinit, [])),
        set(sf('JcUnit2DecalGameResources', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcUnit2DecalGameResources', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcUnit2DecalGameResources', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcUnit2DecalGameResources', 'instance'), new('JcUnit2DecalGameResources', []))], []),
        ret(sf('JcUnit2DecalGameResources', 'instance'))]).

    
jmethod('JcUnit2DecalGameResources', s, jnew, [],
    [ret(alloc('JcUnit2DecalGameResources', jinit_JcUnit2DecalGameResources, [], false))]).

jmethod('JcUnit2DecalGameResources', i, jinit_JcUnit2DecalGameResources, [],
    [nop,
        do(nv(this, 'JcBasicGameResources', jinit_JcBasicGameResources, [])),
        local(l_ROOT, "/unit_decal"),
        local(l_SMALL, "_30_by_30.png"),
        local(l_MEDIUM, l_SMALL),
        local(l_SIZE_FOUR, l_SMALL),
        local(l_SIZE_FIVE, l_SMALL),
        local(l_SIZE_SIX, l_SMALL),
        local(l_SIZE, arr([l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX])),
        do(sup(this, 'JcBasicGameResources', jm_init, [l_ROOT, l_SIZE]))]).

    
jmethod('JcUnit2DecalGameResources', i, jm_append, [l_ROOT, l_sizeString],
    [nop,
        do(sup(this, 'JcBasicGameResources', jm_append, [l_ROOT, l_sizeString]))]).

    
jmethod('JcUnit2DecalGameResources', i, jm_getString, [],
    [nop,
        if(scall('JcAndroidUtil', jm_isAndroid, []), [
            ret(send(scall('JcGameGraphicsResourceUtil', jm_getInstance, []), jm_getStringForFeature, [fld(scall('JcGraphicsFeatureFactory', jm_getInstance, []), f_SPRITE_QUARTER_ROTATION_GRAPHICS)]))], [
            ret(sup(this, 'JcBasicGameResources', jm_getString, []))])]).

