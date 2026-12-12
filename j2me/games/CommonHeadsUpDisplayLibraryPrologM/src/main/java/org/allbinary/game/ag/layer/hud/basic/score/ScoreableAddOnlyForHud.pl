% Generated Code Do Not Modify

jclass('JcScoreableAddOnlyForHud', 'JcScoreable', [], [f_scoreHudWidget = null], [], 'org.allbinary.game.ag.layer.hud.basic.score', class).

jmethod('JcScoreableAddOnlyForHud', s, jclinit, [],
    [nop,
        do(scall('JcScoreable', jclinit, []))]).

    
jmethod('JcScoreableAddOnlyForHud', s, jnew, [l_scoreVectorGraphic],
    [ret(alloc('JcScoreableAddOnlyForHud', jinit_JcScoreableAddOnlyForHud, [l_scoreVectorGraphic], false))]).

jmethod('JcScoreableAddOnlyForHud', i, jinit_JcScoreableAddOnlyForHud, [l_scoreVectorGraphic],
    [nop,
        do(nv(this, 'JcScoreable', jinit_JcScoreable, [0])),
        set(fld(this, f_scoreHudWidget), l_scoreVectorGraphic),
        do(send(send(this, jm_getScoreHudWidget, []), jm_set, [0]))]).

    
jmethod('JcScoreableAddOnlyForHud', i, jm_removePoints, [l_points],
    [nop]).

    
jmethod('JcScoreableAddOnlyForHud', i, jm_addPoints, [l_points],
    [nop,
        do(sup(this, 'JcScoreable', jm_addPoints, [l_points])),
        do(send(send(this, jm_getScoreHudWidget, []), jm_add, [l_points]))]).

    
jmethod('JcScoreableAddOnlyForHud', i, jm_getScoreHudWidget, [],
    [nop,
        ret(fld(this, f_scoreHudWidget))]).

