% Generated Code Do Not Modify

jclass('JcNumberOnOwnGroupSequenceAIFactory', 'JObject', [], [f_logUtil = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcNumberOnOwnGroupSequenceAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcNumberOnOwnGroupSequenceAIFactory', s, jnew, [],
    [ret(alloc('JcNumberOnOwnGroupSequenceAIFactory', jinit_JcNumberOnOwnGroupSequenceAIFactory, [], false))]).

jmethod('JcNumberOnOwnGroupSequenceAIFactory', i, jinit_JcNumberOnOwnGroupSequenceAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcNumberOnOwnGroupSequenceAIFactory', i, jm_getInstance, [l_hashtable, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [nop,
        local(l_integerArray, fld(scall('JcNumberInSameGroupSequence', jm_getInstance, []), f_NUMBER_ON_SAME_TEAM_SEQUENCE)),
        local(l_list, new('JcBasicArrayListD', [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_integerArray)), [do(pre(l_index, i, 1))], [
            local(l_integerCanBeNull, send(l_hashtable, jm_get, [idx(l_integerArray, l_index)])),
            if(eq(l_integerCanBeNull, null), [
                break], []),
            do(send(l_list, jm_add, [l_integerCanBeNull]))]),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Total AI Properties: "])),
        do(send(l_stringBuffer, jm_appendint, [send(l_list, jm_size, [])])),
        do(send(l_stringBuffer, jm_append, [" == Total AI: "])),
        do(send(l_stringBuffer, jm_appendint, [alen(l_artificialIntelligenceInterface)])),
        do(send(l_stringBuffer, jm_append, [" + 1"])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE)])),
        if(cmp(gt, bin(i, sub, alen(l_artificialIntelligenceInterface), 1), send(l_list, jm_size, [])), [
            throw(new('JcException', ["Not enough AI properties."]))], []),
        if(cmp(lt, bin(i, sub, alen(l_artificialIntelligenceInterface), 1), send(l_list, jm_size, [])), [
            throw(new('JcException', ["Too Many AI properties."]))], []),
        local(l_numberOnSameTeam, newarr([send(l_list, jm_size, [])], null)),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_numberOnSameTeam)), [do(pre(l_index, i, 1))], [
            set(idx(l_numberOnSameTeam, l_index), idx(fld(l_list, f_objectArray), l_index))]),
        ret(new('JcNumberOnOwnGroupSequenceAI', [l_numberOnSameTeam, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput]))]).

