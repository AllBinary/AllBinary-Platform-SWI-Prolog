% Generated Code Do Not Modify

jclass('JcUniqueTokens', 'JObject', [], [f_specialCharacters = null], [], 'org.allbinary.logic.string.tokens', class).

jmethod('JcUniqueTokens', s, jclinit, [],
    [nop]).

    
jmethod('JcUniqueTokens', s, jnew, [],
    [ret(alloc('JcUniqueTokens', jinit_JcUniqueTokens, [], false))]).

jmethod('JcUniqueTokens', i, jinit_JcUniqueTokens, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_specialCharacters), new('JcBasicArrayListD', [])),
        do(send(fld(this, f_specialCharacters), jm_add, ["!"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["@"])),
        do(send(fld(this, f_specialCharacters), jm_add, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_POUND)])),
        do(send(fld(this, f_specialCharacters), jm_add, ["$"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["%"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["^"])),
        do(send(fld(this, f_specialCharacters), jm_add, [fld(scall('JcCommonSeps', jm_getInstance, []), f_AMPERSAND)])),
        do(send(fld(this, f_specialCharacters), jm_add, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_STAR)])),
        do(send(fld(this, f_specialCharacters), jm_add, ["("])),
        do(send(fld(this, f_specialCharacters), jm_add, [")"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["-"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["_"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["+"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["="])),
        do(send(fld(this, f_specialCharacters), jm_add, [jesc("\\\\")])),
        do(send(fld(this, f_specialCharacters), jm_add, ["|"])),
        do(send(fld(this, f_specialCharacters), jm_add, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
        do(send(fld(this, f_specialCharacters), jm_add, [","])),
        do(send(fld(this, f_specialCharacters), jm_add, ["<"])),
        do(send(fld(this, f_specialCharacters), jm_add, [">"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["?"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["/"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["~"])),
        do(send(fld(this, f_specialCharacters), jm_add, ["`"]))]).

    
jmethod('JcUniqueTokens', i, jm_getWhithoutDashesAndSkipNumberOnlyTokens, [l_stringVector],
    [nop,
        try([
            local(l_hashSet, new('JcHashSet', [])),
            local(l_index, 0),
            local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
            while(cmp(lt, l_index, send(l_stringVector, jm_size, [])), [
                local(l_keywords, send(l_stringVector, jm_get, [l_index])),
                local(l_tokenizer, new('JcTokenizer', [fld(l_commonSeps, f_COMMA)])),
                local(l_keywordVector, send(l_tokenizer, jm_getTokensFromString, [l_keywords, new('JcBasicArrayListD', [])])),
                for([local(l_forIndex, 0)], cmp(lt, l_forIndex, send(l_keywordVector, jm_size, [])), [do(pre(l_forIndex, i, 1))], [
                    local(l_cleanString, send(l_keywordVector, jm_get, [l_forIndex])),
                    set(l_cleanString, send(l_cleanString, jm_trim, [])),
                    if(ne(sendh(l_cleanString, jm_indexOf, [45], ['C']), neg(i, 1)), [
                        set(l_cleanString, send(new('JcReplace', ["-", fld(l_commonSeps, f_SPACE)]), jm_all, [l_cleanString]))], []),
                    do(send(l_hashSet, jm_add, [l_cleanString])),
                    if(ne(sendh(l_cleanString, jm_indexOf, [32], ['C']), neg(i, 1)), [
                        local(l_spaceTokenizer, new('JcTokenizer', [fld(l_commonSeps, f_SPACE)])),
                        local(l_subKeywordVector, send(l_spaceTokenizer, jm_getTokensFromString, [l_cleanString, new('JcBasicArrayListD', [])])),
                        for([local(l_spaceIndex, 0)], cmp(lt, l_spaceIndex, send(l_subKeywordVector, jm_size, [])), [do(pre(l_spaceIndex, i, 1))], [
                            local(l_subCleanString, send(l_subKeywordVector, jm_get, [l_spaceIndex])),
                            if(and(not(send(this, jm_isSpecialCharacter, [l_subCleanString])), not(send(this, jm_numberOnly, [l_subCleanString]))), [
                                do(send(l_hashSet, jm_add, [l_subCleanString]))], [])])], [])]),
                do(pre(l_index, i, 1))]),
            ret(l_hashSet)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcUniqueTokens', i, jm_numberOnly, [l_subCleaningString],
    [nop,
        try([
            do(scall('JcInteger', jm_parseInt, [l_subCleaningString])),
            ret(true)], [c(['JcNumberFormatException'], l_e, [
            ret(false)])], none)]).

    
jmethod('JcUniqueTokens', i, jm_isSpecialCharacter, [l_subCleaningString],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, send(fld(this, f_specialCharacters), jm_size, [])), [do(pre(l_index, i, 1))], [
            if(eq(send(l_subCleaningString, jm_compareTo, [send(fld(this, f_specialCharacters), jm_get, [l_index])]), 0), [
                ret(true)], [])]),
        ret(false)]).

