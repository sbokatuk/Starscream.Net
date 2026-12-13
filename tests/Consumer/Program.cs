using System;
using Selector = ObjCRuntime.Selector;
using Class = ObjCRuntime.Class;
#if MACCATALYST
using Starscream.Net.Mac;
#else
using Starscream.Net.iOS;
#endif

using var engine = new NativeEngine();
if (Constants.StarscreamVersionString.Length == 0 || Constants.StarscreamVersionNumber <= 0 ||
    engine.Handle == IntPtr.Zero ||
    !engine.RespondsToSelector(new Selector("URLSession:webSocketTask:didOpenWithProtocol:")) ||
    Class.GetHandle("_TtC10Starscream19FoundationTransport") == IntPtr.Zero)
{
    throw new InvalidOperationException("The Starscream native classes or delegate selector could not be loaded.");
}
Console.WriteLine("Starscream consumer passed");
