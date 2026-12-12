% Generated Code Do Not Modify

jclass('JcTerrainEventFactory', 'JObject', ['JcAllBinaryEventObjectFactoryInterface'], [], [], 'org.allbinary.game.terrain', class).

jmethod('JcTerrainEventFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcTerrainEventFactory', s, jnew, [],
    [ret(alloc('JcTerrainEventFactory', jinit_JcTerrainEventFactory, [], false))]).

jmethod('JcTerrainEventFactory', i, jinit_JcTerrainEventFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTerrainEventFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcTerrainEvent', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

