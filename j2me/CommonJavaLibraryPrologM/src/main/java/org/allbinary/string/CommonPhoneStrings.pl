% Generated Code Do Not Modify

jclass('JcCommonPhoneStrings', 'JObject', [], [f_UP = null, f_DOWN = null, f_LEFT = null, f_RIGHT = null, f_ZERO = null, f_ONE = null, f_TWO = null, f_THREE = null, f_FOUR = null, f_FIVE = null, f_SIX = null, f_SEVEN = null, f_EIGHT = null, f_NINE = null, f_POUND = null, f_STAR = null, f_FIRE = null], ['instance' = null], 'org.allbinary.string', class).

jmethod('JcCommonPhoneStrings', s, jclinit, [],
    [nop,
        set(sf('JcCommonPhoneStrings', 'instance'), new('JcCommonPhoneStrings', []))]).

jmethod('JcCommonPhoneStrings', s, jnew, [],
    [ret(alloc('JcCommonPhoneStrings', jinit_JcCommonPhoneStrings, [], false))]).

jmethod('JcCommonPhoneStrings', i, jinit_JcCommonPhoneStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_UP), "UP"),
        set(fld(this, f_DOWN), "DOWN"),
        set(fld(this, f_LEFT), "LEFT"),
        set(fld(this, f_RIGHT), "RIGHT"),
        set(fld(this, f_ZERO), "0"),
        set(fld(this, f_ONE), "1"),
        set(fld(this, f_TWO), "2"),
        set(fld(this, f_THREE), "3"),
        set(fld(this, f_FOUR), "4"),
        set(fld(this, f_FIVE), "5"),
        set(fld(this, f_SIX), "6"),
        set(fld(this, f_SEVEN), "7"),
        set(fld(this, f_EIGHT), "8"),
        set(fld(this, f_NINE), "9"),
        set(fld(this, f_POUND), "#"),
        set(fld(this, f_STAR), "*"),
        set(fld(this, f_FIRE), "FIRE")]).

    
jmethod('JcCommonPhoneStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCommonPhoneStrings', 'instance'))]).

