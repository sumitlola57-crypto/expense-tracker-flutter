# Fix ExportHelper share API error

The `ExportHelper.exportToCsv` method is using an incorrect API for the `share_plus` package version `10.1.2`. It currently tries to use `SharePlus.instance.share` and `ShareParams`, which are not available in this version.

## Proposed Changes

### [Component Name]

#### [MODIFY] [export_helper.dart](file:///D:/expense_tracker/lib/utils/export_helper.dart)
Update the sharing logic to use `Share.shareXFiles`, which is the correct static method for version `10.1.2`.

## Verification Plan

### Automated Tests
- Run `flutter analyze` to ensure no more errors in `lib/utils/export_helper.dart`.
