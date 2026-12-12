% Generated Code Do Not Modify

jclass('JcLastFetchHighScoresFactory', 'JObject', [], [f_highScoresArray = null], ['instance' = null], 'org.allbinary.game.score', class).

jmethod('JcLastFetchHighScoresFactory', s, jclinit, [],
    [nop,
        set(sf('JcLastFetchHighScoresFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcLastFetchHighScoresFactory', s, jnew, [],
    [ret(alloc('JcLastFetchHighScoresFactory', jinit_JcLastFetchHighScoresFactory, [], false))]).

jmethod('JcLastFetchHighScoresFactory', i, jinit_JcLastFetchHighScoresFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_highScoresArray), fld(scall('JcNoHighScoresFactory', jm_getInstance, []), f_NO_HIGH_SCORES))]).

    
jmethod('JcLastFetchHighScoresFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcLastFetchHighScoresFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcLastFetchHighScoresFactory', 'instance'), new('JcLastFetchHighScoresFactory', []))], []),
        ret(sf('JcLastFetchHighScoresFactory', 'instance'))]).

