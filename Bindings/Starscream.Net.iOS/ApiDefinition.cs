using Foundation;

namespace Starscream.Net.iOS {

    [Static]
    partial interface Constants
    {
        // extern double StarscreamVersionNumber;
        [Field("StarscreamVersionNumber", "__Internal")]
        double StarscreamVersionNumber { get; }

    }

    // @interface FoundationTransport : NSObject <NSStreamDelegate>
    [BaseType(typeof(NSObject), Name = "_TtC10Starscream19FoundationTransport")]
    [DisableDefaultCtor]
    interface FoundationTransport : INSStreamDelegate
    {
        // -(void)stream:(NSStream * _Nonnull)aStream handleEvent:(NSStreamEvent)eventCode;
#if NET7_0
        [Export("stream:handleEvent:")]
        void Stream(NSStream aStream, NSStreamEvent eventCode);
#endif
    }

    // @interface NativeEngine : NSObject <NSURLSessionDataDelegate, NSURLSessionWebSocketDelegate>
    [BaseType(typeof(NSObject), Name = "_TtC10Starscream12NativeEngine")]
    interface NativeEngine : INSUrlSessionDataDelegate, INSUrlSessionWebSocketDelegate
    {
        // -(void)URLSession:(NSURLSession * _Nonnull)session webSocketTask:(NSURLSessionWebSocketTask * _Nonnull)webSocketTask didOpenWithProtocol:(NSString * _Nullable)protocol;
#if NET7_0
        [Export("URLSession:webSocketTask:didOpenWithProtocol:")]
        void URLSession(NSUrlSession session, NSUrlSessionWebSocketTask webSocketTask, [NullAllowed] string protocol);
#endif

        // -(void)URLSession:(NSURLSession * _Nonnull)session webSocketTask:(NSURLSessionWebSocketTask * _Nonnull)webSocketTask didCloseWithCode:(NSURLSessionWebSocketCloseCode)closeCode reason:(NSData * _Nullable)reason;
#if NET7_0
        [Export("URLSession:webSocketTask:didCloseWithCode:reason:")]
        void URLSession(NSUrlSession session, NSUrlSessionWebSocketTask webSocketTask, NSUrlSessionWebSocketCloseCode closeCode, [NullAllowed] NSData reason);
#endif

        // -(void)URLSession:(NSURLSession * _Nonnull)session task:(NSURLSessionTask * _Nonnull)task didCompleteWithError:(NSError * _Nullable)error;
#if NET7_0
        [Export("URLSession:task:didCompleteWithError:")]
        void URLSession(NSUrlSession session, NSUrlSessionTask task, [NullAllowed] NSError error);
#endif
    }

}


