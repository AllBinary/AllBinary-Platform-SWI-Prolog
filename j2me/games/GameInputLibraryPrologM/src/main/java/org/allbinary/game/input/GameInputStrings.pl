% Generated Code Do Not Modify

jclass('JcGameInputStrings', 'JObject', [], [f_PROCESS_INPUT = null, f_KEY_PRESSED = null, f_KEY_RELEASED = null, f_KEY_REPEATED = null, f_ON_PRESS_GAME_KEY = null, f_ON_DOWN_GAME_KEY = null, f_ON_UP_GAME_KEY = null, f_NO_KEY = null, f_ADD_KEY_EVENT = null, f_REMOVE_KEY_EVENT = null, f_STRAFE_LEFT = null, f_STRAFE_RIGHT = null, f_PROCESS_MOTION_INPUT = null, f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY = null, f_ENABLE_PLAYER_GAME_INPUTS = null, f_ENABLE_PLAYER_GAME_INPUT = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcGameInputStrings', s, jclinit, [],
    [nop,
        set(sf('JcGameInputStrings', 'instance'), new('JcGameInputStrings', []))]).

jmethod('JcGameInputStrings', s, jnew, [],
    [ret(alloc('JcGameInputStrings', jinit_JcGameInputStrings, [], false))]).

jmethod('JcGameInputStrings', i, jinit_JcGameInputStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PROCESS_INPUT), "processInput"),
        set(fld(this, f_KEY_PRESSED), "keyPressed"),
        set(fld(this, f_KEY_RELEASED), "keyReleased"),
        set(fld(this, f_KEY_REPEATED), "keyRepeated"),
        set(fld(this, f_ON_PRESS_GAME_KEY), "onPressGameKeyEvent"),
        set(fld(this, f_ON_DOWN_GAME_KEY), "onDownGameKeyEvent"),
        set(fld(this, f_ON_UP_GAME_KEY), "onUpGameKeyEvent"),
        set(fld(this, f_NO_KEY), "Key Code Not Mapped For Game: "),
        set(fld(this, f_ADD_KEY_EVENT), "addGameKeyEvent"),
        set(fld(this, f_REMOVE_KEY_EVENT), "removeGameKeyEvent"),
        set(fld(this, f_STRAFE_LEFT), "strafeLeft"),
        set(fld(this, f_STRAFE_RIGHT), "strafeRight"),
        set(fld(this, f_PROCESS_MOTION_INPUT), "processMotionInput"),
        set(fld(this, f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY), "updateCurrentTouchInputFactory"),
        set(fld(this, f_ENABLE_PLAYER_GAME_INPUTS), "Enabling PlayerGameInputs: "),
        set(fld(this, f_ENABLE_PLAYER_GAME_INPUT), "Enabling PlayerGameInput: ")]).

    
jmethod('JcGameInputStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameInputStrings', 'instance'))]).

