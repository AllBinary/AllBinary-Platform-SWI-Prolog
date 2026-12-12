% Generated Code Do Not Modify

jclass('JcCommonSeps', 'JObject', [], [f_NEW_LINE = null, f_SEMICOLON = null, f_EQUALS = null, f_SPACE = null, f_COMMA = null, f_COLON = null, f_PERIOD = null, f_UNDERSCORE = null, f_COLON_SEP = null, f_COMMA_SEP = null, f_PARENTHESIS_OPEN = null, f_PARENTHESIS_CLOSE = null, f_BRACE_OPEN = null, f_BRACE_CLOSE = null, f_BRACKET_OPEN = null, f_BRACKET_CLOSE = null, f_DASH = null, f_PERCENT = null, f_AMPERSAND = null, f_FORWARD_SLASH = null, f_BACK_SLASH = null, f_QUESTION = null, f_QUOTE = null, f_QUOTE_END = null, f_COMMENT = null, f_INDENT = null], ['instance' = null], 'org.allbinary.string', class).

jmethod('JcCommonSeps', s, jclinit, [],
    [nop,
        set(sf('JcCommonSeps', 'instance'), new('JcCommonSeps', []))]).

jmethod('JcCommonSeps', s, jnew, [],
    [ret(alloc('JcCommonSeps', jinit_JcCommonSeps, [], false))]).

jmethod('JcCommonSeps', i, jinit_JcCommonSeps, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NEW_LINE), jesc("\\n")),
        set(fld(this, f_SEMICOLON), ";"),
        set(fld(this, f_EQUALS), "="),
        set(fld(this, f_SPACE), " "),
        set(fld(this, f_COMMA), ","),
        set(fld(this, f_COLON), ":"),
        set(fld(this, f_PERIOD), "."),
        set(fld(this, f_UNDERSCORE), "_"),
        set(fld(this, f_COLON_SEP), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_COLON)]), jm_append, [fld(this, f_SPACE)]), jm_toString, [])),
        set(fld(this, f_COMMA_SEP), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_COMMA)]), jm_append, [fld(this, f_SPACE)]), jm_toString, [])),
        set(fld(this, f_PARENTHESIS_OPEN), "("),
        set(fld(this, f_PARENTHESIS_CLOSE), ")"),
        set(fld(this, f_BRACE_OPEN), "{"),
        set(fld(this, f_BRACE_CLOSE), "}"),
        set(fld(this, f_BRACKET_OPEN), "["),
        set(fld(this, f_BRACKET_CLOSE), "]"),
        set(fld(this, f_DASH), "-"),
        set(fld(this, f_PERCENT), "%"),
        set(fld(this, f_AMPERSAND), "&"),
        set(fld(this, f_FORWARD_SLASH), "/"),
        set(fld(this, f_BACK_SLASH), jesc("\\\\")),
        set(fld(this, f_QUESTION), "?"),
        set(fld(this, f_QUOTE), jesc("\\\"")),
        set(fld(this, f_QUOTE_END), jesc("\\\",")),
        set(fld(this, f_COMMENT), "//"),
        set(fld(this, f_INDENT), "    ")]).

    
jmethod('JcCommonSeps', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCommonSeps', 'instance'))]).

