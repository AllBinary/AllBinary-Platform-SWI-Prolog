% Generated Code Do Not Modify

jclass('JcSelectedRTSLayersPlayerDowngradeGameInputProcessor', 'JcSelectedRTSLayersPlayerGameInputProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcSelectedRTSLayersPlayerDowngradeGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSelectedRTSLayersPlayerGameInputProcessor', jclinit, []))]).

    
jmethod('JcSelectedRTSLayersPlayerDowngradeGameInputProcessor', s, jnew, [l_selectedRTSLayersPlayerGameInput],
    [ret(alloc('JcSelectedRTSLayersPlayerDowngradeGameInputProcessor', jinit_JcSelectedRTSLayersPlayerDowngradeGameInputProcessor, [l_selectedRTSLayersPlayerGameInput], false))]).

jmethod('JcSelectedRTSLayersPlayerDowngradeGameInputProcessor', i, jinit_JcSelectedRTSLayersPlayerDowngradeGameInputProcessor, [l_selectedRTSLayersPlayerGameInput],
    [nop,
        do(nv(this, 'JcSelectedRTSLayersPlayerGameInputProcessor', jinit_JcSelectedRTSLayersPlayerGameInputProcessor, [l_selectedRTSLayersPlayerGameInput]))]).

    
jmethod('JcSelectedRTSLayersPlayerDowngradeGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_selectedRTSLayersPlayerGameInput), jm_downgrade, []))]).

