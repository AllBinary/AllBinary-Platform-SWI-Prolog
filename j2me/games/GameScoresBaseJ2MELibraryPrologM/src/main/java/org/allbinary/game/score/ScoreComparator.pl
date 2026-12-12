% Generated Code Do Not Modify

jclass('JcScoreComparator', 'JObject', ['JcRecordComparator'], [f_logUtil = null, f_isHighestBest = false], [], 'org.allbinary.game.score', class).

jmethod('JcScoreComparator', s, jclinit, [],
    [nop]).

    
jmethod('JcScoreComparator', s, jnew, [l_isHighestBest],
    [ret(alloc('JcScoreComparator', jinit_JcScoreComparator, [l_isHighestBest], false))]).

jmethod('JcScoreComparator', i, jinit_JcScoreComparator, [l_isHighestBest],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isHighestBest), l_isHighestBest)]).

    
jmethod('JcScoreComparator', i, jm_getBestScore, [],
    [nop,
        ret(cond(fld(this, f_isHighestBest), sf('JcLong', 'MAX_VALUE'), 0))]).

    
jmethod('JcScoreComparator', i, jm_compare, [l_recordOne, l_recordTwo],
    [nop,
        local(l_byteArrayInputStreamOne, new('JcByteArrayInputStream', [l_recordOne])),
        local(l_inputStreamOne, new('JcDataInputStream', [l_byteArrayInputStreamOne])),
        local(l_byteArrayInputStreamTwo, new('JcByteArrayInputStream', [l_recordTwo])),
        local(l_inputStreamTwo, new('JcDataInputStream', [l_byteArrayInputStreamTwo])),
        local(l_scoreOne, 0),
        local(l_scoreTwo, 0),
        try([
            do(send(l_inputStreamOne, jm_readUTF, [])),
            do(send(l_inputStreamTwo, jm_readUTF, [])),
            set(l_scoreOne, send(l_inputStreamOne, jm_readLong, [])),
            set(l_scoreTwo, send(l_inputStreamTwo, jm_readLong, []))], [c(['JcEOFException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "compare", l_e]))]), c(['JcIOException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "compare", l_e]))]), c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "compare", l_e]))])], none),
        if(fld(this, f_isHighestBest), [
            ret(send(this, jm_getHighTooLow, [l_scoreOne, l_scoreTwo]))], [
            ret(send(this, jm_getLowTooHigh, [l_scoreOne, l_scoreTwo]))])]).

    
jmethod('JcScoreComparator', i, jm_getHighTooLow, [l_scoreOne, l_scoreTwo],
    [nop,
        if(cmp(gt, l_scoreOne, l_scoreTwo), [
            ret(sf('JcRecordComparator', 'PRECEDES'))], [
            if(cmp(lt, l_scoreOne, l_scoreTwo), [
            ret(sf('JcRecordComparator', 'FOLLOWS'))], [
            ret(sf('JcRecordComparator', 'EQUIVALENT'))])])]).

    
jmethod('JcScoreComparator', i, jm_getLowTooHigh, [l_scoreOne, l_scoreTwo],
    [nop,
        if(cmp(lt, l_scoreOne, l_scoreTwo), [
            ret(sf('JcRecordComparator', 'PRECEDES'))], [
            if(cmp(gt, l_scoreOne, l_scoreTwo), [
            ret(sf('JcRecordComparator', 'FOLLOWS'))], [
            ret(sf('JcRecordComparator', 'EQUIVALENT'))])])]).

