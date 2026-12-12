% Generated Code Do Not Modify

jclass('JcCollidableBaseBehavior', 'JObject', ['JcCollidableInterface'], [f_logUtil = null, f_commonStrings = null, f_layerCollisionUtil = null, f_collidable = false], [], 'org.allbinary.game.collision', class).

jmethod('JcCollidableBaseBehavior', s, jclinit, [],
    [nop]).

    
jmethod('JcCollidableBaseBehavior', s, jnew, [l_collidable],
    [ret(alloc('JcCollidableBaseBehavior', jinit_JcCollidableBaseBehavior, [l_collidable], false))]).

jmethod('JcCollidableBaseBehavior', i, jinit_JcCollidableBaseBehavior, [l_collidable],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_layerCollisionUtil), scall('JcLayerCollisionUtil', jm_getInstance, [])),
        set(fld(this, f_collidable), true),
        set(fld(this, f_collidable), l_collidable)]).

    
jmethod('JcCollidableBaseBehavior', i, jm_update, [],
    [nop]).

    
jmethod('JcCollidableBaseBehavior', i, jm_getName, [],
    [nop,
        ret(send(send(this, jm_getClass, []), jm_getName, []))]).

    
jmethod('JcCollidableBaseBehavior', i, jm_setCollidable, [l_collidable],
    [nop,
        set(fld(this, f_collidable), l_collidable)]).

    
jmethod('JcCollidableBaseBehavior', i, jm_isCollidable, [l_ownerLayer],
    [nop,
        ret(fld(this, f_collidable))]).

    
jmethod('JcCollidableBaseBehavior', i, jm_collide, [l_ownerLayer, l_allbinaryCollidableLayer],
    [nop,
        throw(new('JcException', [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_COLON_SEP)]), jm_append, [send(send(this, jm_getClass, []), jm_getName, [])]), jm_toString, [])]))]).

    
jmethod('JcCollidableBaseBehavior', i, jm_isCollision, [l_ownerLayer, l_collisionLayer],
    [nop,
        ret(send(fld(this, f_layerCollisionUtil), jm_isCollision, [l_ownerLayer, l_collisionLayer]))]).

    
jmethod('JcCollidableBaseBehavior', i, jm_isCollisionInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        ret(send(fld(this, f_layerCollisionUtil), jm_isCollision, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))]).

    
jmethod('JcCollidableBaseBehavior', i, jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcCollidableBaseBehavior', i, jm_paint, [l_ownerLayer, l_graphics],
    [nop]).

    
jmethod('JcCollidableBaseBehavior', i, jm_getCollisionTypeWith, [l_layerInterface],
    [nop,
        ret(fld(scall('JcCollisionTypeFactory', jm_getInstance, []), f_NONE))]).

