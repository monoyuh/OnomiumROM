# Minimal package allowlist. No GApps, no bloat.
ONOMIUM_PACKAGES := \
    Settings \
    SettingsProvider \
    SystemUI \
    Launcher3QuickStep \
    Phone \
    TeleService \
    Telecom \
    TelephonyProvider \
    Contacts \
    ContactsProvider \
    Messaging \
    MmsService \
    DeskClock \
    DocumentsUI \
    DownloadProvider \
    DownloadProviderUi \
    Bluetooth \
    PackageInstaller \
    PermissionController \
    Shell \
    StorageManager \
    ExternalStorageProvider \
    MediaProvider \
    HTMLViewer \
    KeyChain \
    Stk \
    CellBroadcastReceiver \
    NfcNci \
    Tag \
    com.android.nfc_extras

# Browser2/Camera2 are optional; include only if small and useful
ONOMIUM_OPTIONAL_PACKAGES := \
    Browser2 \
    Camera2 \
    Gallery2
