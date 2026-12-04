const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const module = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    for (include_folders) |folder| {
        module.addIncludePath(b.path(folder));
    }
    const flags = &[_][]const u8{ "-std=c99", "-fno-strict-aliasing" };
    for (source_folders) |group| {
        module.addCSourceFiles(.{ .root = b.path(group.folder), .files = group.files, .flags = flags });
    }
    if (target.result.os.tag == .windows) {
        module.linkSystemLibrary("bcrypt", .{});
    }

    const library = b.addLibrary(.{
        .name = "mbedtls",
        .linkage = .static,
        .root_module = module,
    });
    for (public_header_folders) |folder| {
        library.installHeadersDirectory(b.path(folder), "", .{ .include_extensions = &.{".h"} });
    }
    b.installArtifact(library);
}

const public_header_folders = [_][]const u8{
    "include",
    "tf-psa-crypto/include",
    "tf-psa-crypto/drivers/builtin/include",
};

const include_folders = [_][]const u8{
    "include",
    "library",
    "tf-psa-crypto/include",
    "tf-psa-crypto/core",
    "tf-psa-crypto/dispatch",
    "tf-psa-crypto/drivers/builtin/include",
    "tf-psa-crypto/drivers/builtin/src",
    "tf-psa-crypto/extras",
    "tf-psa-crypto/platform",
    "tf-psa-crypto/utilities",
};


const tls_sources = [_][]const u8{
    "debug.c",
    "error.c",
    "mbedtls_config.c",
    "mps_reader.c",
    "mps_trace.c",
    "pkcs7.c",
    "ssl_cache.c",
    "ssl_ciphersuites.c",
    "ssl_client.c",
    "ssl_cookie.c",
    "ssl_debug_helpers_generated.c",
    "ssl_msg.c",
    "ssl_ticket.c",
    "ssl_tls.c",
    "ssl_tls12_client.c",
    "ssl_tls12_server.c",
    "ssl_tls13_client.c",
    "ssl_tls13_generic.c",
    "ssl_tls13_keys.c",
    "ssl_tls13_server.c",
    "timing.c",
    "version.c",
    "version_features.c",
    "x509.c",
    "x509_create.c",
    "x509_crl.c",
    "x509_crt.c",
    "x509_csr.c",
    "x509_oid.c",
    "x509write.c",
    "x509write_crt.c",
    "x509write_csr.c",
};

const crypto_core_sources = [_][]const u8{
    "psa_crypto.c",
    "psa_crypto_client.c",
    "psa_crypto_driver_wrappers_no_static.c",
    "psa_crypto_random.c",
    "psa_crypto_slot_management.c",
    "psa_crypto_storage.c",
    "psa_its_file.c",
    "psa_util.c",
    "tf_psa_crypto_config.c",
    "tf_psa_crypto_version.c",
};

const crypto_builtin_sources = [_][]const u8{
    "aes.c",
    "aesce.c",
    "aesni.c",
    "aria.c",
    "bignum.c",
    "bignum_core.c",
    "bignum_mod.c",
    "bignum_mod_raw.c",
    "block_cipher.c",
    "camellia.c",
    "ccm.c",
    "chacha20.c",
    "chacha20_neon.c",
    "chachapoly.c",
    "cipher.c",
    "cipher_wrap.c",
    "cmac.c",
    "ctr_drbg.c",
    "ecdsa.c",
    "ecjpake.c",
    "ecp.c",
    "ecp_curves.c",
    "ecp_curves_new.c",
    "entropy.c",
    "entropy_poll.c",
    "gcm.c",
    "hmac_drbg.c",
    "md5.c",
    "poly1305.c",
    "psa_crypto_aead.c",
    "psa_crypto_cipher.c",
    "psa_crypto_ecp.c",
    "psa_crypto_ffdh.c",
    "psa_crypto_hash.c",
    "psa_crypto_mac.c",
    "psa_crypto_pake.c",
    "psa_crypto_rsa.c",
    "psa_crypto_xof.c",
    "psa_util_internal.c",
    "ripemd160.c",
    "rsa.c",
    "rsa_alt_helpers.c",
    "sha1.c",
    "sha256.c",
    "sha3.c",
    "sha512.c",
};

const crypto_extras_sources = [_][]const u8{
    "lmots.c",
    "lms.c",
    "md.c",
    "nist_kw.c",
    "pk.c",
    "pk_ecc.c",
    "pk_rsa.c",
    "pk_wrap.c",
    "pkparse.c",
    "pkwrite.c",
};

const crypto_platform_sources = [_][]const u8{
    "memory_buffer_alloc.c",
    "platform.c",
    "platform_util.c",
    "threading.c",
};

const crypto_utilities_sources = [_][]const u8{
    "asn1parse.c",
    "asn1write.c",
    "base64.c",
    "constant_time.c",
    "oid.c",
    "pem.c",
    "pkcs5.c",
};
const source_folders = [_]struct { folder: []const u8, files: []const []const u8 }{
    .{ .folder = "library", .files = &tls_sources },
    .{ .folder = "tf-psa-crypto/core", .files = &crypto_core_sources },
    .{ .folder = "tf-psa-crypto/drivers/builtin/src", .files = &crypto_builtin_sources },
    .{ .folder = "tf-psa-crypto/extras", .files = &crypto_extras_sources },
    .{ .folder = "tf-psa-crypto/platform", .files = &crypto_platform_sources },
    .{ .folder = "tf-psa-crypto/utilities", .files = &crypto_utilities_sources },
};
