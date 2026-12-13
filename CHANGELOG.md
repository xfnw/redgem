# changelog

## unreleased

## 1.1.3 - 2026-12-13

### changed
- switched rustls crypto providers to aws-lc-rs, as the ring crypto
  provider has been deprecated

## 1.1.2 - 2026-09-01

### fixed
- removing /dev/null while redgem is daemonizing will no longer result
  in an abort
- rust's cross-platform path types are no longer used for referring to
  paths in zip files, since zip file names always have unix-like
  semantics regardless of platform
- procfs is no longer checked for the current executable on
  non-unix-like platforms
- there is now a limit on concurrent connections, instead of crashing
  upon running out of file descriptors

## 1.1.1 - 2026-04-12

### fixed
- non-UTF-8 filenames in zip files will no longer result in a panic

## 1.1.0 - 2026-01-27

### added
- support for being dispatched tcp connections over unix domain
  socket ancillary data has been added. this is gated behind the
  `recvfd` feature and is intended for use with [calico(1)]
- a `--version` switch to get the version and enabled features has
  been added

[calico(1)]: https://git.causal.agency/pounce/about/calico.1

### fixed
- when sni is available, requests with an incorrect host not matching
  sni are now rejected

## 1.0.3 - 2025-10-08

### fixed
- requests with a query string are now rejected, since redgem does not
  support asking for input
- failure to read a request will no longer erroneously report that it
  was too long

## 1.0.2 - 2025-07-12

### fixed
- file extensions for mime type guessing are now case insensitive
- visiting an index page without a trailing slash will now redirect,
  and visiting normal files with a trailing slash is no longer
  accepted, in order to avoid breaking relative links
- errors while opening the zip are no longer eaten when daemonizing

## 1.0.1 - 2025-06-28

### changed
- response timeout increased from 5 minutes to 10 minutes

## 1.0.0 - 2025-05-30
initial release
