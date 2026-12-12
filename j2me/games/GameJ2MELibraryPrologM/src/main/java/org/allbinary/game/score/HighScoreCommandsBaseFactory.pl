% Generated Code Do Not Modify

jclass('JcHighScoreCommandsBaseFactory', 'JObject', [], [f_logUtil = null, f_HIGH_SCORE_COMMANDS = null], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoreCommandsBaseFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcHighScoreCommandsBaseFactory', s, jnew, [l_HIGH_SCORE_COMMANDS],
    [ret(alloc('JcHighScoreCommandsBaseFactory', jinit_JcHighScoreCommandsBaseFactory, [l_HIGH_SCORE_COMMANDS], false))]).

jmethod('JcHighScoreCommandsBaseFactory', i, jinit_JcHighScoreCommandsBaseFactory, [l_HIGH_SCORE_COMMANDS],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_HIGH_SCORE_COMMANDS), l_HIGH_SCORE_COMMANDS)]).

    
jmethod('JcHighScoreCommandsBaseFactory', i, jm_isHighScoreCommand, [l_command],
    [nop,
        for([local(l_index, bin(i, sub, alen(fld(this, f_HIGH_SCORE_COMMANDS)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(eq(l_command, idx(fld(this, f_HIGH_SCORE_COMMANDS), l_index)), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcHighScoreCommandsBaseFactory', i, jm_getIndex, [l_command],
    [nop,
        for([local(l_index, bin(i, sub, alen(fld(this, f_HIGH_SCORE_COMMANDS)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(eq(l_command, idx(fld(this, f_HIGH_SCORE_COMMANDS), l_index)), [
                ret(l_index)], [])]),
        throw(new('JcException', ["No Such Command"]))]).

