% Generated Code Do Not Modify

jclass('JcUnitGameResources', 'JcBasicGameResources', [], [f_NAME = null, f_RESOURCE_ICON_ANIMATION = null, f_RESOURCE_ICON_BUILD = null, f_RESOURCE_ICON = null, f_ICON_SIZE = null], ['ICON' = null, 'BUILD' = null, 'DESTROY' = null, 'ICON_BUILD' = null], 'org.allbinary.game.layer.unit', class).

jmethod('JcUnitGameResources', s, jclinit, [],
    [nop,
        do(scall('JcBasicGameResources', jclinit, [])),
        set(sf('JcUnitGameResources', 'ICON'), "_icon"),
        set(sf('JcUnitGameResources', 'BUILD'), "_build"),
        set(sf('JcUnitGameResources', 'DESTROY'), "_destroy"),
        set(sf('JcUnitGameResources', 'ICON_BUILD'), cat(str("_icon"), str(sf('JcUnitGameResources', 'BUILD'))))]).

    
jmethod('JcUnitGameResources', s, jnew, [],
    [ret(alloc('JcUnitGameResources', jinit_JcUnitGameResources, [], false))]).

jmethod('JcUnitGameResources', i, jinit_JcUnitGameResources, [],
    [nop,
        do(nv(this, 'JcBasicGameResources', jinit_JcBasicGameResources, [])),
        set(fld(this, f_NAME), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_RESOURCE_ICON_ANIMATION), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_RESOURCE_ICON_BUILD), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_RESOURCE_ICON), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_ICON_SIZE), "_64_by_64.png")]).

    
jmethod('JcUnitGameResources', i, jm_append, [l_ROOT, l_sizeString],
    [nop,
        do(sup(this, 'JcBasicGameResources', jm_append, [l_ROOT, l_sizeString])),
        local(l_string, send(scall('JcGameGraphicsResourceUtil', jm_getInstance, []), jm_getName, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [sf('JcUnitGameResources', 'DESTROY')])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_string])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_sizeString])),
        set(fld(this, f_RESOURCE_DESTROY), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [sf('JcUnitGameResources', 'ICON')])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        set(fld(this, f_RESOURCE_ICON_ANIMATION), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [sf('JcUnitGameResources', 'ICON')])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_string])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [fld(this, f_ICON_SIZE)])),
        set(fld(this, f_RESOURCE_ICON), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [sf('JcUnitGameResources', 'ICON_BUILD')])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_string])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [fld(this, f_ICON_SIZE)])),
        set(fld(this, f_RESOURCE_ICON_BUILD), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, []))]).

    
jmethod('JcUnitGameResources', i, jm_getString, [],
    [nop,
        if(scall('JcAndroidUtil', jm_isAndroid, []), [
            ret(send(scall('JcGameGraphicsResourceUtil', jm_getInstance, []), jm_getStringForFeature, [fld(scall('JcGraphicsFeatureFactory', jm_getInstance, []), f_SPRITE_QUARTER_ROTATION_GRAPHICS)]))], [
            ret(sup(this, 'JcBasicGameResources', jm_getString, []))])]).

