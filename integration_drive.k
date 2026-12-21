namespace integration_drive;
import std;
import .internal.integration_drive_core;

struct DriveListResult {
    ok:              bool = false,
    rc:              i64  = 0,
    files:           i64  = 0,
    has_next_token:  bool = false,
    next_offset:     i64  = -1,
    retry_after_sec: i64  = 0,
}

inline fn drive_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_drive_page_size_or_offset"; }
    if rc == 2 { return "drive_quota_exceeded_429"; }
    return "unknown_drive_error";
}

inline fn list_files(
    total_files: i64,
    offset:      i64,
    page_size:   i64,
    http_status: i64,
    retry_after: i64,
) -> DriveListResult {
    if total_files < 0 || offset < 0 || offset > total_files || page_size < 1 || page_size > 1000 {
        return DriveListResult { ok: false, rc: 1, .. };
    }
    if http_status == 429 {
        let w = if retry_after > 0 { retry_after } else { 1 };
        return DriveListResult { ok: false, rc: 2, retry_after_sec: w, .. };
    }
    let take = integration_drive_core::min_i64(total_files - offset, page_size);
    let more = offset + take < total_files;
    return DriveListResult {
        ok:              true,
        rc:              0,
        files:           take,
        has_next_token:  more,
        next_offset:     if more { offset + take } else { -1 },
        retry_after_sec: 0,
    };
}
