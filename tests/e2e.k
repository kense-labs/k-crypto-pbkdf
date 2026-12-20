import std;
import crypto_pbkdf from "..";
fn main() {
    // RFC 7914 section 11, first test vector.
    let want = "\x55\xac\x04\x6e\x56\xe3\x08\x9f\xec\x16\x91\xc2\x25\x44\xb6\x05\xf9\x41\x85\x21\x6d\xde\x04\x65\xe6\x8b\x9d\x57\xc2\x0d\xac\xbc\x49\xca\x9c\xcc\xf1\x79\xb6\x45\x99\x16\x64\xb3\x9d\x77\xef\x31\x7c\x71\xb8\x45\xb1\xe3\x0b\xd5\x09\x11\x20\x41\xd3\xa1\x97\x83"; var out = str("!"); var key = crypto_pbkdf::Key { .. };
    assert(crypto_pbkdf::init(key, "PBKDF2-HMAC-SHA256", "passwd", 2) == 0);
    var bad = str(want); bad[31] ^= 1; assert(crypto_pbkdf::stretch_checked(key, "salt", 1, bad, out) == 5 && out.len == 1);
    assert(crypto_pbkdf::pbkdf_diagnostic(crypto_pbkdf::stretch_key(key, "salt", 2, 64, out)) == "work limit");
    assert(crypto_pbkdf::init(key, "unknown", "other", 1) == 1 && crypto_pbkdf::stretch_checked(key, "salt", 1, want, out) == 0 && out[1..] == want);
    crypto_pbkdf::release(key); assert(crypto_pbkdf::stretch_key(key, "salt", 1, 32, out) == 2 && out.len == 65);
    assert(crypto_pbkdf::init(key, "PBKDF2-HMAC-SHA256", "password", 4096) == 0 && crypto_pbkdf::stretch_key(key, "salt", 4096, 32, out) == 0 && out[65..] == "\xc5\xe4\x78\xd5\x92\x88\xc8\x41\xaa\x53\x0d\xb6\x84\x5c\x4c\x8d\x96\x28\x93\xa0\x01\xce\x4e\x11\xa4\x96\x38\x73\xaa\x98\x13\x4a");
    var pw65: u8[65] = [65; 65]; var salt60: u8[60] = [66; 60]; var salt56: u8[56] = [67; 56];
    var k2 = crypto_pbkdf::Key { .. }; var o2 = str("");
    assert(crypto_pbkdf::init(k2, "PBKDF2-HMAC-SHA256", pw65[..], 4) == 0);
    assert(crypto_pbkdf::stretch_key(k2, salt60[..], 1, 32, o2) == 0 && crypto_pbkdf::stretch_key(k2, salt56[..], 1, 32, o2) == 0 && o2.len == 64);
    print("E2E OK");
}
