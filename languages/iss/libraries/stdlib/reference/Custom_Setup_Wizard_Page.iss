/// Creates a wizard page containing edit boxes.
function CreateInputQueryPage(const AfterID: Integer; const ACaption, ADescription, ASubCaption: String): TInputQueryWizardPage;

/// Creates a wizard page containing checkboxes or radio buttons. If Exclusive is True , radio buttons are displayed instead of checkboxes, and only one item in the list may be selected at a time. If ListBox is True , the checkboxes or radio buttons are placed inside a scrollable list box.
function CreateInputOptionPage(const AfterID: Integer; const ACaption, ADescription, ASubCaption: String; Exclusive, ListBox: Boolean): TInputOptionWizardPage;

/// Creates a wizard page that contains edit boxes and Browse buttons for selecting directories. If AAppendDir is True , the value of ANewFolderName will be appended onto any folder name the user clicks. If AAppendDir is False and ANewFolderName is not empty, a Make New Folder button will be shown that creates a new folder with the specified default name.
function CreateInputDirPage(const AfterID: Integer; const ACaption, ADescription, ASubCaption: String; AAppendDir: Boolean; ANewFolderName: String): TInputDirWizardPage;

/// Creates a wizard page that contains edit boxes and Browse buttons for selecting files.
function CreateInputFilePage(const AfterID: Integer; const ACaption, ADescription, ASubCaption: String): TInputFileWizardPage;

/// Creates a wizard page containing only static text. The AMsg parameter specifies the text to display.
function CreateOutputMsgPage(const AfterID: Integer; const ACaption, ADescription, AMsg: String): TOutputMsgWizardPage;

/// Creates a wizard page containing static text as well as a read-only, multi-line edit control, capable of displaying RTF text. The ASubCaption parameter specifies the static text to display. AMsg specifies the text to assign to the edit control.
function CreateOutputMsgMemoPage(const AfterID: Integer; const ACaption, ADescription, ASubCaption: String; const AMsg: AnsiString): TOutputMsgMemoWizardPage;

/// Creates a wizard page containing static text as well as a progress bar (which is hidden by default). Unlike the other types of wizard pages, progress pages are not displayed as part of the normal page sequence (note that there is no AfterID parameter). A progress page can only be displayed programmatically by calling its Show method.
function CreateOutputProgressPage(const ACaption, ADescription: String): TOutputProgressWizardPage;

/// Creates a wizard page containing static text as well as a marquee progress bar. See CreateOutputProgressPage for information on how to work with progress pages.
function CreateOutputMarqueeProgressPage(const ACaption, ADescription: String): TOutputMarqueeProgressWizardPage;

/// Creates a wizard page to download files and show progress. Set OnDownloadProgress to a function to be informed of progress, or nil otherwise. Unlike the other types of wizard pages, progress pages are not displayed as part of the normal page sequence (note that there is no AfterID parameter). A progress page can only be displayed programmatically by calling its Show method.
function CreateDownloadPage(const ACaption, ADescription: String; const OnDownloadProgress: TOnDownloadProgress): TDownloadWizardPage;

/// Creates a wizard page to extract archives and show progress. The supported archive formats, beyond .7z , and the support for password-protected and multi-volume archives, depend on the ArchiveExtraction [Setup] section directive. To allow the extraction of archives with custom extensions, such as self-extracting archives, call MapArchiveExtensions . Set OnExtractionProgress to a function to be informed of progress, or nil otherwise. Unlike the other types of wizard pages, progress pages are not displayed as part of the normal page sequence (note that there is no AfterID parameter). A progress page can only be displayed programmatically by calling its Show method.
function CreateExtractionPage(const ACaption, ADescription: String; const OnExtractionProgress: TOnExtractionProgress): TExtractionWizardPage;

/// Creates a custom wizard page. The page is empty by default; you have to create your own controls afterward and place them on the page (by setting their Parent properties to the Surface property of the TWizardPage instance returned by this function).
function CreateCustomPage(const AfterID: Integer; const ACaption, ADescription: String): TWizardPage;

/// Creates a form. The form is empty by default; you have to create your own controls afterward and place them on the form (by setting their Parent properties to the TSetupForm instance returned by this function).
function CreateCustomForm(const ClientWidth, ClientHeight: Integer; const KeepSizeX, KeepSizeY: Boolean): TSetupForm;

/// Given a page ID , returns a TWizardPage instance. Call this if, for example, you need to get at the surface of a page and only know its ID . An exception will be raised if an invalid page ID is specified.
function PageFromID(const ID: Integer): TWizardPage;

/// Given a page ID , returns a position index. Call this if, for example, you want to check whether a page is positioned before a certain other page.
function PageIndexFromID(const ID: Integer): NativeInt;

/// Takes an X coordinate or width and returns it scaled to fit the size of the current dialog font. If you use the default font settings with standard DPI (100%), then X is returned unchanged.
function ScaleX(X: Integer): Integer;

/// Takes a Y coordinate or height and returns it scaled to fit the size of the current dialog font. If you use the default font settings with standard DPI (100%), then Y is returned unchanged.
function ScaleY(Y: Integer): Integer;

/// Initializes the given bitmap button with an icon from the given icon file using the given background color for transparent parts. See InitializeBitmapImageFromIcon for more information.
function InitializeBitmapButtonFromIcon(const BitmapButton: TBitmapButton; const IconFilename: String; const BkColor: TColor; const AscendingTrySizes: TArrayOfInteger): Boolean;

/// Initializes the given bitmap image with an icon from the given icon file using the given background color for transparent parts. The bitmap image should be scaled already and the function will load the largest fitting icon which has a size from the given array of sizes. After loading the function will set the size of the bitmap image to the loaded size. The array must be sorted already from smallest to highest size. If no match is found in the array (for example, because it is empty), the minimum of the bitmap image's width and height will be used as the size. Returns True if the icon could be loaded, False otherwise.
function InitializeBitmapImageFromIcon(const BitmapImage: TBitmapImage; const IconFilename: String; const BkColor: TColor; const AscendingTrySizes: TArrayOfInteger): Boolean;

/// Initializes the given bitmap button with a system-defined stock icon from the given stock icon id ( Siid ) using the given background color for transparent parts. See InitializeBitmapImageFromStockIcon for more information.
function InitializeBitmapButtonFromStockIcon(const BitmapButton: TBitmapButton; const Siid: Integer; const BkColor: TColor; const AscendingTrySizes: TArrayOfInteger): Boolean;

/// Initializes the given bitmap image with a system-defined stock icon from the given stock icon id ( Siid ) using the given background color for transparent parts. The bitmap image should be scaled already and the function will load the largest fitting icon which has a size from the given array of sizes. After loading the function will set the size of the bitmap image to the loaded size. The array must be sorted already from smallest to highest size. If no match is found in the array (for example, because it is empty), the minimum of the bitmap image's width and height will be used as the size. Unlike InitializeBitmapImageFromIcon , this function supports arbitrary sizes. Returns True if the icon could be loaded, False otherwise.
function InitializeBitmapImageFromStockIcon(const BitmapImage: TBitmapImage; const Siid: Integer; const BkColor: TColor; const AscendingTrySizes: TArrayOfInteger): Boolean;
