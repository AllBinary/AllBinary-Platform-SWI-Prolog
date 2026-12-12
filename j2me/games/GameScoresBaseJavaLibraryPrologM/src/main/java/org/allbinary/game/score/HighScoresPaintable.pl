% Generated Code Do Not Modify

jclass('JcHighScoresPaintable', 'JcPaintable', ['JcColorChangeListener', 'JcUpdateMyFontInterface'], [f_displayInfoSingleton = null, f_myFontProcessor = null, f_basicColor = null, f_highScores = null, f_anchor = 0, f_charHeight = 0], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoresPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcHighScoresPaintable', s, jnew, [],
    [ret(alloc('JcHighScoresPaintable', jinit_JcHighScoresPaintable, [], false))]).

jmethod('JcHighScoresPaintable', i, jinit_JcHighScoresPaintable, [],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)),
        set(fld(this, f_highScores), scall('JcNullHighScoresSingletonFactory', jm_getInstance, [])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT'))]).

    
jmethod('JcHighScoresPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_charHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcHighScoresPaintable', i, jm_onEvent, [l_eventObject],
    [nop,
        local(l_colorChangeEvent, l_eventObject),
        set(fld(this, f_basicColor), send(l_colorChangeEvent, jm_getBasicColorP, []))]).

    
jmethod('JcHighScoresPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_width, send(fld(this, f_displayInfoSingleton), jm_getLastWidth, [])),
        local(l_height, send(fld(this, f_displayInfoSingleton), jm_getLastHeight, [])),
        do(send(l_graphics, jm_setColor, [send(send(this, jm_getBasicColorP, []), jm_intValue, [])])),
        local(l_heading, send(fld(this, f_highScores), jm_getHeading, [])),
        local(l_topScoresWidth, bin(i, shr, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [l_heading]), 1)),
        local(l_charHeight, fld(this, f_charHeight)),
        do(send(l_graphics, jm_drawString, [l_heading, bin(i, sub, bin(i, shr, l_width, 1), l_topScoresWidth), l_charHeight, fld(this, f_anchor)])),
        do(send(l_graphics, jm_drawString, [send(fld(this, f_highScores), jm_getColumnOneHeading, []), 10, bin(i, mul, l_charHeight, 3), fld(this, f_anchor)])),
        local(l_columnTwoHeading, send(fld(this, f_highScores), jm_getColumnTwoHeading, [])),
        local(l_columnTwoHeadingWidth, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [l_columnTwoHeading])),
        do(send(l_graphics, jm_drawString, [l_columnTwoHeading, bin(i, sub, bin(i, sub, l_width, 10), l_columnTwoHeadingWidth), bin(i, mul, l_charHeight, 3), fld(this, f_anchor)])),
        local(l_index, 4),
        local(l_largestSecondColumnWidth, l_columnTwoHeadingWidth),
        local(l_list, send(fld(this, f_highScores), jm_getList, [])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_vectorIndex, 0),
        local(l_highScore, null),
        while(and(cmp(lt, l_vectorIndex, l_size), cmp(lt, bin(i, mul, l_charHeight, l_index), bin(i, sub, l_height, bin(i, mul, l_charHeight, 2)))), [
            set(l_highScore, idx(fld(l_list, f_objectArray), l_vectorIndex)),
            local(l_nextScoreWidth, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [send(l_highScore, jm_getScoreString, [])])),
            if(cmp(gt, l_nextScoreWidth, l_largestSecondColumnWidth), [
                set(l_largestSecondColumnWidth, l_nextScoreWidth)], []),
            do(pre(l_vectorIndex, i, 1))]),
        set(l_vectorIndex, 0),
        while(and(cmp(lt, l_vectorIndex, l_size), cmp(lt, bin(i, mul, l_charHeight, l_index), bin(i, sub, l_height, bin(i, mul, l_charHeight, 2)))), [
            set(l_highScore, idx(fld(l_list, f_objectArray), l_vectorIndex)),
            do(send(l_graphics, jm_drawString, [send(l_highScore, jm_getName, []), 10, bin(i, mul, l_charHeight, l_index), fld(this, f_anchor)])),
            do(send(l_graphics, jm_drawString, [send(l_highScore, jm_getScoreString, []), bin(i, sub, bin(i, sub, l_width, 10), l_largestSecondColumnWidth), bin(i, mul, l_charHeight, l_index), fld(this, f_anchor)])),
            do(pre(l_index, i, 1)),
            do(pre(l_vectorIndex, i, 1))])]).

    
jmethod('JcHighScoresPaintable', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcPaintable', jm_setBasicColorP, [l_basicColor]))], []),
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcHighScoresPaintable', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcHighScoresPaintable', i, jm_setHighScores, [l_highScores],
    [nop,
        set(fld(this, f_highScores), l_highScores)]).

