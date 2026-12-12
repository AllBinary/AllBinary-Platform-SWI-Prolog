% Generated Code Do Not Modify

jclass('JcCountedPickedUpLayerInterfaceFactoryPool', 'JObject', [], [f_list = null], ['SINGLETON' = null], 'org.allbinary.game.layer.pickup', class).

jmethod('JcCountedPickedUpLayerInterfaceFactoryPool', s, jclinit, [],
    [nop,
        set(sf('JcCountedPickedUpLayerInterfaceFactoryPool', 'SINGLETON'), new('JcCountedPickedUpLayerInterfaceFactoryPool', []))]).

    
jmethod('JcCountedPickedUpLayerInterfaceFactoryPool', s, jnew, [],
    [ret(alloc('JcCountedPickedUpLayerInterfaceFactoryPool', jinit_JcCountedPickedUpLayerInterfaceFactoryPool, [], false))]).

jmethod('JcCountedPickedUpLayerInterfaceFactoryPool', i, jinit_JcCountedPickedUpLayerInterfaceFactoryPool, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcCountedPickedUpLayerInterfaceFactoryPool', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

    
jmethod('JcCountedPickedUpLayerInterfaceFactoryPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCountedPickedUpLayerInterfaceFactoryPool', 'SINGLETON'))]).

    
jmethod('JcCountedPickedUpLayerInterfaceFactoryPool', s, jm_init, [],
    [nop,
        set(sf('JcCountedPickedUpLayerInterfaceFactoryPool', 'SINGLETON'), new('JcCountedPickedUpLayerInterfaceFactoryPool', []))]).

