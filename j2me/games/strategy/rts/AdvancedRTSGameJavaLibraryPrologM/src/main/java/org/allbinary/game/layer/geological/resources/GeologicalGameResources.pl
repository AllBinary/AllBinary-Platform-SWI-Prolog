% Generated Code Do Not Modify

jclass('JcGeologicalGameResources', 'JcBasicGameResources', [], [], ['instance' = null], 'org.allbinary.game.layer.geological.resources', class).

jmethod('JcGeologicalGameResources', s, jclinit, [],
    [nop,
        do(scall('JcBasicGameResources', jclinit, [])),
        set(sf('JcGeologicalGameResources', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcGeologicalGameResources', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGeologicalGameResources', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGeologicalGameResources', 'instance'), new('JcGeologicalGameResources', []))], []),
        ret(sf('JcGeologicalGameResources', 'instance'))]).

    
jmethod('JcGeologicalGameResources', s, jnew, [],
    [ret(alloc('JcGeologicalGameResources', jinit_JcGeologicalGameResources, [], false))]).

jmethod('JcGeologicalGameResources', i, jinit_JcGeologicalGameResources, [],
    [nop,
        do(nv(this, 'JcBasicGameResources', jinit_JcBasicGameResources, [])),
        local(l_ROOT, "/resource"),
        local(l_SMALL, "_20_by_20.png"),
        local(l_MEDIUM, l_SMALL),
        local(l_SIZE_FOUR, l_SMALL),
        local(l_SIZE_FIVE, l_SMALL),
        local(l_SIZE_SIX, l_SMALL),
        local(l_SIZE, arr([l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX])),
        do(sup(this, 'JcBasicGameResources', jm_init, [l_ROOT, l_SIZE]))]).

    
jmethod('JcGeologicalGameResources', i, jm_append, [l_ROOT, l_sizeString],
    [nop,
        do(sup(this, 'JcBasicGameResources', jm_append, [l_ROOT, l_sizeString]))]).

    
jmethod('JcGeologicalGameResources', i, jm_getString, [],
    [nop,
        if(scall('JcAndroidUtil', jm_isAndroid, []), [
            ret(send(scall('JcGameGraphicsResourceUtil', jm_getInstance, []), jm_getStringForFeature, [fld(scall('JcGraphicsFeatureFactory', jm_getInstance, []), f_SPRITE_QUARTER_ROTATION_GRAPHICS)]))], [
            ret(sup(this, 'JcBasicGameResources', jm_getString, []))])]).

