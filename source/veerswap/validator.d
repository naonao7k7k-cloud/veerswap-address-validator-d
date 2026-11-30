module veerswap.validator;

import std.ascii : isAlphaNum, isDigit, isHexDigit;
import std.string : startsWith, toLower;

struct ValidationResult {
    bool valid;
    bool memoRequired;
    string network;
    string reason;
}

bool isValidEvmAddress(string addr) @safe pure nothrow {
    if (addr.length != 42 || !addr.startsWith("0x")) return false;
    foreach (ch; addr[2 .. $]) {
        if (!isHexDigit(ch)) return false;
    }
    return true;
}

bool isValidTronAddress(string addr) @safe pure nothrow {
    if (addr.length != 34 || addr[0] != 'T') return false;
    foreach (ch; addr) {
        if (!isAlphaNum(ch) || ch == '0' || ch == 'O' || ch == 'I' || ch == 'l') return false;
    }
    return true;
}

bool isValidBitcoinAddress(string addr) @safe pure nothrow {
    string lower = addr.toLower();
    if (lower.startsWith("bc1q") || lower.startsWith("bc1p")) {
        return addr.length >= 42 && addr.length <= 62;
    }
    if (addr.length >= 26 && addr.length <= 35 && (addr[0] == '1' || addr[0] == '3')) {
        foreach (ch; addr) {
            if (!isAlphaNum(ch) || ch == '0' || ch == 'O' || ch == 'I' || ch == 'l') return false;
        }
        return true;
    }
    return false;
}

bool isValidXrpAddress(string addr) @safe pure nothrow {
    if (addr.length < 25 || addr.length > 35 || addr[0] != 'r') return false;
    foreach (ch; addr) {
        if (!isAlphaNum(ch) || ch == '0' || ch == 'O' || ch == 'I' || ch == 'l') return false;
    }
    return true;
}

bool isValidNumericTag(string tag) @safe pure nothrow {
    if (tag.length == 0 || tag.length > 10) return false;
    foreach (ch; tag) {
        if (!isDigit(ch)) return false;
    }
    return true;
}

ValidationResult validateDestination(string network, string address, string memo = "") @safe pure nothrow {
    string net = network.toLower();
    if (net == "eth" || net == "ethereum" || net == "erc20" || net == "arbitrum" || net == "base") {
        bool ok = isValidEvmAddress(address);
        return ValidationResult(ok, false, net, ok ? "valid EVM address" : "invalid 0x EVM address");
    }
    if (net == "trx" || net == "tron" || net == "trc20") {
        bool ok = isValidTronAddress(address);
        return ValidationResult(ok, false, net, ok ? "valid TRON address" : "invalid T-prefix TRON address");
    }
    if (net == "btc" || net == "bitcoin") {
        bool ok = isValidBitcoinAddress(address);
        return ValidationResult(ok, false, net, ok ? "valid Bitcoin address" : "invalid Bitcoin address");
    }
    if (net == "xrp" || net == "ripple") {
        bool ok = isValidXrpAddress(address);
        bool tagOk = memo.length == 0 || isValidNumericTag(memo);
        return ValidationResult(ok && tagOk, true, net, (ok && tagOk) ? "valid XRP address" : "invalid XRP address or tag");
    }
    return ValidationResult(false, false, net, "unsupported network");
}
