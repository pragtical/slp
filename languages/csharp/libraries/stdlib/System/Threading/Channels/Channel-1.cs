using System.Threading.Channels;

/// <summary>Provides a base class for channels that support reading and writing elements of type `T`.</summary>
public class Channel<T> : Channel<T,T> {
}
