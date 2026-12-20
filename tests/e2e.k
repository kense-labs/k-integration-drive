import std;
import integration_drive from "..";

fn main() {
    // 01: list 1200 files with max page_size=1000 then tail 200
    let r1 = integration_drive::list_files(1200, 0, 1000, 200, 0);
    assert(r1.ok && r1.files == 1000 && r1.has_next_token && r1.next_offset == 1000);
    let r2 = integration_drive::list_files(1200, 1000, 1000, 200, 0);
    assert(r2.ok && r2.files == 200 && !r2.has_next_token && r2.next_offset == -1);

    // 02: diagnostics for page_size=1001 and 429 quota
    let e1 = integration_drive::list_files(10, 0, 1001, 200, 0);
    assert(!e1.ok && e1.rc == 1 && integration_drive::drive_diagnostic(e1.rc) == "invalid_drive_page_size_or_offset");
    let e2 = integration_drive::list_files(10, 0, 100, 429, 60);
    assert(!e2.ok && e2.rc == 2 && e2.retry_after_sec == 60 && integration_drive::drive_diagnostic(e2.rc) == "drive_quota_exceeded_429");

    // 03: empty folder
    let r0 = integration_drive::list_files(0, 0, 50, 200, 0);
    assert(r0.ok && r0.files == 0 && !r0.has_next_token);
    // diagnostic coverage
    assert(integration_drive::drive_diagnostic(0) == "ok");
    assert(integration_drive::drive_diagnostic(1) == "invalid_drive_page_size_or_offset");
    assert(integration_drive::drive_diagnostic(2) == "drive_quota_exceeded_429");
    assert(integration_drive::drive_diagnostic(99) == "unknown_drive_error");
    assert(integration_drive::drive_diagnostic(-1) == "unknown_drive_error");
    print("E2E OK");
}
