% Generated Code Do Not Modify

jclass('JcNullAllBinaryGameCanvas', 'JObject', ['JcAllBinaryGameCanvasInterface'], [], ['NULL_ALLBINARY_GAME_CANVAS' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcNullAllBinaryGameCanvas', s, jclinit, [],
    [nop,
        set(sf('JcNullAllBinaryGameCanvas', 'NULL_ALLBINARY_GAME_CANVAS'), new('JcNullAllBinaryGameCanvas', []))]).

jmethod('JcNullAllBinaryGameCanvas', s, jnew, [],
    [ret(alloc('JcNullAllBinaryGameCanvas', jinit_JcNullAllBinaryGameCanvas, [], false))]).

jmethod('JcNullAllBinaryGameCanvas', i, jinit_JcNullAllBinaryGameCanvas, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullAllBinaryGameCanvas', i, jm_getLayerManager, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullAllBinaryGameCanvas', i, jm_addCommand, [l_cmd],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullAllBinaryGameCanvas', i, jm_getHeight, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullAllBinaryGameCanvas', i, jm_getWidth, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullAllBinaryGameCanvas', i, jm_removeCommand, [l_cmd],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullAllBinaryGameCanvas', i, jm_setCommandListener, [l_l],
    [nop,
        throw(new('JcRuntimeException', []))]).

