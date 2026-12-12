% Generated Code Do Not Modify

jclass('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', 'JObject', [], [f_list = null], ['SINGLETON' = null], 'org.allbinary.game.ai', class).

jmethod('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', 'SINGLETON'), new('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', []))]).

jmethod('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', s, jnew, [],
    [ret(alloc('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', jinit_JcArtificialIntelligenceInterfaceFactoryInterfaceFactory, [], false))]).

jmethod('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', i, jinit_JcArtificialIntelligenceInterfaceFactoryInterfaceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))]).

    
jmethod('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', i, jm_clear, [],
    [nop,
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', 'SINGLETON'))]).

    
jmethod('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', i, jm_getInstanceFromCollection, [l_hashtable],
    [nop,
        local(l_typeInteger, send(l_hashtable, jm_get, [sf('JcBasicAI', 'ID')])),
        local(l_type, send(l_typeInteger, jm_intValue, [])),
        local(l_artificialIntelligenceInterfaceFactoryInterface, idx(fld(fld(this, f_list), f_objectArray), bin(i, sub, l_type, 1))),
        ret(l_artificialIntelligenceInterfaceFactoryInterface)]).

    
jmethod('JcArtificialIntelligenceInterfaceFactoryInterfaceFactory', i, jm_add, [l_artificialIntelligenceInterfaceFactoryInterface],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_artificialIntelligenceInterfaceFactoryInterface]))]).

