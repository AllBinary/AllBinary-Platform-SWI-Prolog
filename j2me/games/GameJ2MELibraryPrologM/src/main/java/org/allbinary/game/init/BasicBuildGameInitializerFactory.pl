% Generated Code Do Not Modify

jclass('JcBasicBuildGameInitializerFactory', 'JObject', ['JcGameInitializationInterfaceFactoryInterface'], [], ['NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY' = null], 'org.allbinary.game.init', class).

jmethod('JcBasicBuildGameInitializerFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicBuildGameInitializerFactory', 'NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY'), new('JcBasicBuildGameInitializerFactory', []))]).

jmethod('JcBasicBuildGameInitializerFactory', s, jnew, [],
    [ret(alloc('JcBasicBuildGameInitializerFactory', jinit_JcBasicBuildGameInitializerFactory, [], false))]).

jmethod('JcBasicBuildGameInitializerFactory', i, jinit_JcBasicBuildGameInitializerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicBuildGameInitializerFactory', i, jm_getInstance, [],
    [nop,
        ret(sf('JcBaseGameInitialization', 'NULL_BASE_GAME_INITIALIZATION'))]).

