% Generated Code Do Not Modify

jclass('JcCollidableInterface', 'JObject', ['JcNamedInterface'], [], [], 'org.allbinary.game.collision', interface).

jmethod('JcCollidableInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcCollidableInterface', i, jm_isCollidable, [l_ownerLayer],
    [abstract('JcCollidableInterface.isCollidable')]).

    
jmethod('JcCollidableInterface', i, jm_isCollision, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [abstract('JcCollidableInterface.isCollision')]).

    
jmethod('JcCollidableInterface', i, jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [abstract('JcCollidableInterface.collide')]).

    
jmethod('JcCollidableInterface', i, jm_getCollisionTypeWith, [l_layerInterface],
    [abstract('JcCollidableInterface.getCollisionTypeWith')]).

