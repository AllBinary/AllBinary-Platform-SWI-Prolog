% Generated Code Do Not Modify

jclass('JcHighScores', 'JObject', ['JcHighScoresInterface'], [f_orderedHighScoresList = null, f_name = null, f_heading = null, f_columnOneHeading = null, f_columnTwoHeading = null], [], 'org.allbinary.game.score', class).

jmethod('JcHighScores', s, jclinit, [],
    [nop]).

    
jmethod('JcHighScores', s, jnew, [l_name, l_heading, l_columnTwoHeading],
    [ret(alloc('JcHighScores', jinit_JcHighScores, [l_name, l_heading, l_columnTwoHeading], false))]).

jmethod('JcHighScores', i, jinit_JcHighScores, [l_name, l_heading, l_columnTwoHeading],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_orderedHighScoresList), new('JcBasicArrayListD', [])),
        set(fld(this, f_columnOneHeading), "Name"),
        set(fld(this, f_name), l_name),
        set(fld(this, f_heading), l_heading),
        set(fld(this, f_columnTwoHeading), l_columnTwoHeading)]).

    
jmethod('JcHighScores', i, jm_setList, [l_orderedHighScoresList],
    [nop,
        set(fld(this, f_orderedHighScoresList), l_orderedHighScoresList)]).

    
jmethod('JcHighScores', i, jm_getList, [],
    [nop,
        ret(fld(this, f_orderedHighScoresList))]).

    
jmethod('JcHighScores', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcHighScores', i, jm_getTotal, [],
    [nop,
        ret(send(send(this, jm_getList, []), jm_size, []))]).

    
jmethod('JcHighScores', i, jm_addHighScore, [l_newHighScore],
    [nop,
        do(send(fld(this, f_orderedHighScoresList), jm_add, [l_newHighScore]))]).

    
jmethod('JcHighScores', i, jm_getHeading, [],
    [nop,
        ret(fld(this, f_heading))]).

    
jmethod('JcHighScores', i, jm_getColumnOneHeading, [],
    [nop,
        ret(fld(this, f_columnOneHeading))]).

    
jmethod('JcHighScores', i, jm_getColumnTwoHeading, [],
    [nop,
        ret(fld(this, f_columnTwoHeading))]).

    
jmethod('JcHighScores', i, jm_isBestScore, [l_newHighScore],
    [nop,
        ret(false)]).

    
jmethod('JcHighScores', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["HighScores: "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_heading)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_TOTAL_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_orderedHighScoresList), jm_size, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

