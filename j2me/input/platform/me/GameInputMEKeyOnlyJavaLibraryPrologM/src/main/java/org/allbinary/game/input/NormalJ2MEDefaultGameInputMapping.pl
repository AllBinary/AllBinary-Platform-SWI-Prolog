% Generated Code Do Not Modify

jclass('JcNormalJ2MEDefaultGameInputMapping', 'JcPersistentInputMapping', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcNormalJ2MEDefaultGameInputMapping', s, jclinit, [],
    [nop,
        do(scall('JcPersistentInputMapping', jclinit, []))]).

    
jmethod('JcNormalJ2MEDefaultGameInputMapping', s, jnew, [],
    [ret(alloc('JcNormalJ2MEDefaultGameInputMapping', jinit_JcNormalJ2MEDefaultGameInputMapping, [], false))]).

jmethod('JcNormalJ2MEDefaultGameInputMapping', i, jinit_JcNormalJ2MEDefaultGameInputMapping, [],
    [nop,
        do(nv(this, 'JcPersistentInputMapping', jinit_JcPersistentInputMapping, [fld(scall('JcGamePersistanceStrings', jm_getInstance, []), f_DEFAULT_INPUT_MAPPING_RECORD_ID)])),
        local(l_inputToGameKeyMapping, send(this, jm_getInputMapping, [])),
        local(l_gameKeyFactory, scall('JcGameKeyFactory', jm_getInstance, [])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_UP), fld(l_gameKeyFactory, f_KEY_NUM2)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEFT), fld(l_gameKeyFactory, f_KEY_NUM4)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_RIGHT), fld(l_gameKeyFactory, f_KEY_NUM6)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_DOWN), fld(l_gameKeyFactory, f_KEY_NUM8)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM1), fld(l_gameKeyFactory, f_GAME_A)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM3), fld(l_gameKeyFactory, f_GAME_B)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM7), fld(l_gameKeyFactory, f_GAME_C)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM9), fld(l_gameKeyFactory, f_GAME_D)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEVEL_DOWN), fld(l_gameKeyFactory, f_LEVEL_DOWN)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEVEL_UP), fld(l_gameKeyFactory, f_LEVEL_UP)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_UP), fld(l_gameKeyFactory, f_UP)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_DOWN), fld(l_gameKeyFactory, f_DOWN)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEFT), fld(l_gameKeyFactory, f_LEFT)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_RIGHT), fld(l_gameKeyFactory, f_RIGHT)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_POUND), fld(l_gameKeyFactory, f_KEY_POUND)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_STAR), fld(l_gameKeyFactory, f_KEY_STAR)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM1), fld(l_gameKeyFactory, f_KEY_NUM1)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM3), fld(l_gameKeyFactory, f_KEY_NUM3)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM5), fld(l_gameKeyFactory, f_KEY_NUM5)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM7), fld(l_gameKeyFactory, f_KEY_NUM7)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM9), fld(l_gameKeyFactory, f_KEY_NUM9)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM0), fld(l_gameKeyFactory, f_KEY_NUM0)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM1), fld(l_gameKeyFactory, f_FIRE)]))]).

