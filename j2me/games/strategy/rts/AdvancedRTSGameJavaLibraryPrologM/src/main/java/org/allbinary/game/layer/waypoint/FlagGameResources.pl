% Generated Code Do Not Modify

jclass('JcFlagGameResources', 'JcBasicGameResources', [], [f_NAME = null, f_RESOURCE_ICON_ANIMATION = null, f_RESOURCE_ICON_BUILD = null, f_RESOURCE_ICON = null, f_ICON_SIZE = null], ['ICON' = null, 'BUILD' = null, 'DESTROY' = null, 'ICON_BUILD' = null], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcFlagGameResources', s, jclinit, [],
    [nop,
        do(scall('JcBasicGameResources', jclinit, [])),
        set(sf('JcFlagGameResources', 'ICON'), "_icon"),
        set(sf('JcFlagGameResources', 'BUILD'), "_build"),
        set(sf('JcFlagGameResources', 'DESTROY'), "_destroy"),
        set(sf('JcFlagGameResources', 'ICON_BUILD'), cat(str("_icon"), str(sf('JcFlagGameResources', 'BUILD'))))]).

    
jmethod('JcFlagGameResources', s, jnew, [],
    [ret(alloc('JcFlagGameResources', jinit_JcFlagGameResources, [], false))]).

jmethod('JcFlagGameResources', i, jinit_JcFlagGameResources, [],
    [nop,
        do(nv(this, 'JcBasicGameResources', jinit_JcBasicGameResources, [])),
        set(fld(this, f_NAME), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_RESOURCE_ICON_ANIMATION), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_RESOURCE_ICON_BUILD), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_RESOURCE_ICON), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_ICON_SIZE), "_64_by_64.png")]).

    
jmethod('JcFlagGameResources', i, jm_append, [l_ROOT, l_sizeString],
    [nop,
        do(sup(this, 'JcBasicGameResources', jm_append, [l_ROOT, l_sizeString])),
        local(l_string, send(scall('JcGameGraphicsResourceUtil', jm_getInstance, []), jm_getName, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [sf('JcFlagGameResources', 'DESTROY')])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_string])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_sizeString])),
        set(fld(this, f_RESOURCE_DESTROY), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [sf('JcFlagGameResources', 'ICON')])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        set(fld(this, f_RESOURCE_ICON_ANIMATION), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [sf('JcFlagGameResources', 'ICON')])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_string])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [fld(this, f_ICON_SIZE)])),
        set(fld(this, f_RESOURCE_ICON), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [sf('JcFlagGameResources', 'ICON_BUILD')])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_string])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [fld(this, f_ICON_SIZE)])),
        set(fld(this, f_RESOURCE_ICON_BUILD), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, []))]).

