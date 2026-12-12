% Generated Code Do Not Modify

jclass('JcGameDifficultyFactory', 'JObject', [], [f_level = 0], ['instance' = null], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcGameDifficultyFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameDifficultyFactory', 'instance'), new('JcGameDifficultyFactory', []))]).

jmethod('JcGameDifficultyFactory', s, jnew, [],
    [ret(alloc('JcGameDifficultyFactory', jinit_JcGameDifficultyFactory, [], false))]).

jmethod('JcGameDifficultyFactory', i, jinit_JcGameDifficultyFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_level), 0)]).

    
jmethod('JcGameDifficultyFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameDifficultyFactory', 'instance'))]).

    
jmethod('JcGameDifficultyFactory', i, jm_setLevel, [l_level],
    [nop,
        set(fld(this, f_level), l_level)]).

    
jmethod('JcGameDifficultyFactory', i, jm_getLevel, [],
    [nop,
        ret(fld(this, f_level))]).

