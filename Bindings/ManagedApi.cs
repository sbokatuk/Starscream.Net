using System.Runtime.InteropServices;
using Foundation;

#if MACCATALYST
namespace Starscream.Net.Mac;
#else
namespace Starscream.Net.iOS;
#endif

public static partial class Constants
{
    // The exported C array holds the bytes themselves. It is not a pointer to an NSString.
    public static NSString StarscreamVersionString { get; } = new NSString(
        Marshal.PtrToStringUTF8(NativeLibrary.GetExport(
            NativeLibrary.GetMainProgramHandle(), "StarscreamVersionString"))!);
}

#if NET8_0_OR_GREATER
// The .NET 8 registrar generates the protocol callbacks. Keep the existing virtual methods
// callable without registering their Objective-C selectors a second time.
public partial class FoundationTransport
{
    public virtual void Stream(NSStream aStream, NSStreamEvent eventCode) => HandleEvent(aStream, eventCode);
}

public partial class NativeEngine
{
    public virtual void URLSession(NSUrlSession session, NSUrlSessionWebSocketTask webSocketTask,
        string? protocol) => DidOpen(session, webSocketTask, protocol);

    public virtual void URLSession(NSUrlSession session, NSUrlSessionWebSocketTask webSocketTask,
        NSUrlSessionWebSocketCloseCode closeCode, NSData? reason) => DidClose(session, webSocketTask, closeCode, reason);

    public virtual void URLSession(NSUrlSession session, NSUrlSessionTask task, NSError? error) =>
        DidCompleteWithError(session, task, error);
}
#endif
