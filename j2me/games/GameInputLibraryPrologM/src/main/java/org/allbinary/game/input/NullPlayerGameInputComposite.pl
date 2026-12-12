% Generated Code Do Not Modify

jclass('JcNullPlayerGameInputComposite', 'JObject', ['JcPlayerGameInputCompositeInterface'], [], ['NULL_PLAYER_GAME_INPUT_COMPOSITE' = null], 'org.allbinary.game.input', class).

jmethod('JcNullPlayerGameInputComposite', s, jclinit, [],
    [nop,
        set(sf('JcNullPlayerGameInputComposite', 'NULL_PLAYER_GAME_INPUT_COMPOSITE'), new('JcNullPlayerGameInputComposite', []))]).

jmethod('JcNullPlayerGameInputComposite', s, jnew, [],
    [ret(alloc('JcNullPlayerGameInputComposite', jinit_JcNullPlayerGameInputComposite, [], false))]).

jmethod('JcNullPlayerGameInputComposite', i, jinit_JcNullPlayerGameInputComposite, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullPlayerGameInputComposite', i, jm_getName, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcNullPlayerGameInputComposite', i, jm_processInput, [l_layerManager],
    [nop]).

    
jmethod('JcNullPlayerGameInputComposite', i, jm_initInputProcessors, [],
    [nop]).

    
jmethod('JcNullPlayerGameInputComposite', i, jm_getPlayerGameInput, [],
    [nop,
        ret(scall('JcNoPlayerGameInput', jm_getInstance, []))]).

