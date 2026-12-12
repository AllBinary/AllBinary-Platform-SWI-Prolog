% Generated Code Do Not Modify

jclass('JcScoreHudWidget', 'JcNumberStringHud', [], [], [], 'org.allbinary.game.ag.layer.hud.basic.score', class).

jmethod('JcScoreHudWidget', s, jclinit, [],
    [nop,
        do(scall('JcNumberStringHud', jclinit, []))]).

    
jmethod('JcScoreHudWidget', s, jm_getInstance, [l_maxscore, l_location, l_direction],
    [nop,
        ret(new('JcScoreHudWidget', [l_maxscore, l_location, l_direction, 2, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_GREY)]))]).

    
jmethod('JcScoreHudWidget', s, jnew, [l_maxscore, l_location, l_direction, l_bufferZone, l_basicColor],
    [ret(alloc('JcScoreHudWidget', jinit_JcScoreHudWidget, [l_maxscore, l_location, l_direction, l_bufferZone, l_basicColor], false))]).

jmethod('JcScoreHudWidget', i, jinit_JcScoreHudWidget, [l_maxscore, l_location, l_direction, l_bufferZone, l_basicColor],
    [nop,
        do(nv(this, 'JcNumberStringHud', jinit_JcNumberStringHud, ["Pts ", l_maxscore, l_location, l_direction, l_bufferZone, l_basicColor])),
        set(fld(this, f_updateMaxHeight), 14)]).

    
jmethod('JcScoreHudWidget', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcNumberStringHud', jm_updateMeasurement, [l_graphics]))], []),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_updateMaxWidth), bin(i, mul, send(l_font, jm_getSize, []), 5)),
        do(sup(this, 'JcNumberStringHud', jm_updateMeasurement, [l_graphics]))]).

