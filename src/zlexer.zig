//! ECMAScript lexical analysis with explicit parser context for regex literals
//! and template substitutions. Source slices remain borrowed; release each
//! token's decoded storage with `Token.deinit` using the lexer's allocator.

const token_mod = @import("token.zig");
const lexer_mod = @import("lexer.zig");

pub const TokenType = token_mod.TokenType;
pub const Token = token_mod.Token;
pub const keywordFromLexeme = token_mod.keywordFromLexeme;

pub const Lexer = lexer_mod.Lexer;
pub const LexError = lexer_mod.LexError;
pub const LexContext = lexer_mod.LexContext;
pub const Checkpoint = lexer_mod.Checkpoint;

test {
    _ = @import("token.zig");
    _ = @import("lexer.zig");
}
