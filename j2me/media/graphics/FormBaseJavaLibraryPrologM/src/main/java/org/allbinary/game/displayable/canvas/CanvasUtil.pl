% Generated Code Do Not Modify

jclass('JcCanvasUtil', 'JObject', [], [], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcCanvasUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcCanvasUtil', s, jnew, [],
    [ret(alloc('JcCanvasUtil', jinit_JcCanvasUtil, [], false))]).

jmethod('JcCanvasUtil', i, jinit_JcCanvasUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCanvasUtil', s, jm_getKeyName, [l_key],
    [nop,
        local(l_commonPhoneStrings, scall('JcCommonPhoneStrings', jm_getInstance, [])),
        if(eq(l_key, sf('JcCanvas', 'UP')), [
            ret(fld(l_commonPhoneStrings, f_UP))], [
            if(eq(l_key, sf('JcCanvas', 'DOWN')), [
            ret(fld(l_commonPhoneStrings, f_DOWN))], [
            if(eq(l_key, sf('JcCanvas', 'RIGHT')), [
            ret(fld(l_commonPhoneStrings, f_RIGHT))], [
            if(eq(l_key, sf('JcCanvas', 'LEFT')), [
            ret(fld(l_commonPhoneStrings, f_LEFT))], [
            if(eq(l_key, sf('JcCanvas', 'FIRE')), [
            ret(fld(l_commonPhoneStrings, f_FIRE))], [])])])])]),
        ret("UNKNOWN KEY")]).

