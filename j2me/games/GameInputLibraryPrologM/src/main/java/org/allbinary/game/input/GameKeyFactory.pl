% Generated Code Do Not Modify

jclass('JcGameKeyFactory', 'JObject', [], [f_NONE = null, f_UP = null, f_DOWN = null, f_LEFT = null, f_RIGHT = null, f_KEY_POUND = null, f_KEY_STAR = null, f_KEY_NUM0 = null, f_KEY_NUM1 = null, f_KEY_NUM2 = null, f_KEY_NUM3 = null, f_KEY_NUM4 = null, f_KEY_NUM5 = null, f_KEY_NUM6 = null, f_KEY_NUM7 = null, f_KEY_NUM8 = null, f_KEY_NUM9 = null, f_GAME_A = null, f_GAME_B = null, f_GAME_C = null, f_GAME_D = null, f_FIRE = null, f_LEVEL_DOWN = null, f_LEVEL_UP = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcGameKeyFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameKeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcGameKeyFactory', s, jnew, [],
    [ret(alloc('JcGameKeyFactory', jinit_JcGameKeyFactory, [], false))]).

jmethod('JcGameKeyFactory', i, jinit_JcGameKeyFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NONE), new('JcGameKey', [bin(i, sub, fld(scall('JcInputFactory', jm_getInstance, []), f_MAX), 1), "None"])),
        set(fld(this, f_UP), new('JcGameKey', [sf('JcCanvas', 'UP'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_UP)])),
        set(fld(this, f_DOWN), new('JcGameKey', [sf('JcCanvas', 'DOWN'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_DOWN)])),
        set(fld(this, f_LEFT), new('JcGameKey', [sf('JcCanvas', 'LEFT'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_LEFT)])),
        set(fld(this, f_RIGHT), new('JcGameKey', [sf('JcCanvas', 'RIGHT'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_RIGHT)])),
        set(fld(this, f_KEY_POUND), new('JcGameKey', [sf('JcCanvas', 'KEY_POUND'), "POUND"])),
        set(fld(this, f_KEY_STAR), new('JcGameKey', [sf('JcCanvas', 'KEY_STAR'), "STAR"])),
        set(fld(this, f_KEY_NUM0), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM0'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        set(fld(this, f_KEY_NUM1), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM1'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ONE)])),
        set(fld(this, f_KEY_NUM2), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM2'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_TWO)])),
        set(fld(this, f_KEY_NUM3), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM3'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_THREE)])),
        set(fld(this, f_KEY_NUM4), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM4'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_FOUR)])),
        set(fld(this, f_KEY_NUM5), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM5'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_FIVE)])),
        set(fld(this, f_KEY_NUM6), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM6'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_SIX)])),
        set(fld(this, f_KEY_NUM7), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM7'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_SEVEN)])),
        set(fld(this, f_KEY_NUM8), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM8'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_EIGHT)])),
        set(fld(this, f_KEY_NUM9), new('JcGameKey', [sf('JcCanvas', 'KEY_NUM9'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_NINE)])),
        set(fld(this, f_GAME_A), new('JcGameKey', [sf('JcCanvas', 'GAME_A'), "Game A"])),
        set(fld(this, f_GAME_B), new('JcGameKey', [sf('JcCanvas', 'GAME_B'), "Game B"])),
        set(fld(this, f_GAME_C), new('JcGameKey', [sf('JcCanvas', 'GAME_C'), "Game C"])),
        set(fld(this, f_GAME_D), new('JcGameKey', [sf('JcCanvas', 'GAME_D'), "Game D"])),
        set(fld(this, f_FIRE), new('JcGameKey', [sf('JcCanvas', 'FIRE'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_FIRE)])),
        set(fld(this, f_LEVEL_DOWN), new('JcGameKey', [bin(i, add, sf('JcCanvas', 'KEY_NUM9'), 1), "Cheat Level Up"])),
        set(fld(this, f_LEVEL_UP), new('JcGameKey', [bin(i, add, sf('JcCanvas', 'KEY_NUM9'), 2), "Cheat Level Down"]))]).

    
jmethod('JcGameKeyFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGameKeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGameKeyFactory', 'instance'), new('JcGameKeyFactory', []))], []),
        ret(sf('JcGameKeyFactory', 'instance'))]).

