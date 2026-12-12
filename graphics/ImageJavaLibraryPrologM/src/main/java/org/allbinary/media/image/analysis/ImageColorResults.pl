% Generated Code Do Not Modify

jclass('JcImageColorResults', 'JObject', [], [f_colorRange = null, f_colorAverage = null], [], 'org.allbinary.media.image.analysis', class).

jmethod('JcImageColorResults', s, jclinit, [],
    [nop]).

    
jmethod('JcImageColorResults', s, jnew, [],
    [ret(alloc('JcImageColorResults', jinit_JcImageColorResults, [], false))]).

jmethod('JcImageColorResults', i, jinit_JcImageColorResults, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setColorRange, [new('JcColorRange', [])])),
        do(send(send(this, jm_getColorRange, []), jm_setMaxRed, [neg(i, 1)])),
        do(send(send(this, jm_getColorRange, []), jm_setMaxGreen, [neg(i, 1)])),
        do(send(send(this, jm_getColorRange, []), jm_setMaxBlue, [neg(i, 1)])),
        do(send(send(this, jm_getColorRange, []), jm_setMinRed, [256])),
        do(send(send(this, jm_getColorRange, []), jm_setMinGreen, [256])),
        do(send(send(this, jm_getColorRange, []), jm_setMinBlue, [256])),
        do(send(this, jm_setColorAverage, [new('JcColorAverage', [])]))]).

    
jmethod('JcImageColorResults', i, jm_getColorRange, [],
    [nop,
        ret(fld(this, f_colorRange))]).

    
jmethod('JcImageColorResults', i, jm_setColorRange, [l_colorRange],
    [nop,
        set(fld(this, f_colorRange), l_colorRange)]).

    
jmethod('JcImageColorResults', i, jm_getColorAverage, [],
    [nop,
        ret(fld(this, f_colorAverage))]).

    
jmethod('JcImageColorResults', i, jm_setColorAverage, [l_colorAverage],
    [nop,
        set(fld(this, f_colorAverage), l_colorAverage)]).

