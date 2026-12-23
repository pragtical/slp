"""
Removed in Python 3.13. Manipulate raw audio data.
"""

class error(Exception):
  """
  This exception is raised on all errors, such as unknown number of bytes per sample, etc.
  """

def add(fragment1: Buffer, fragment2: Buffer, width: int, /) -> bytes:
  """
  Return a fragment which is the addition of the two samples passed as parameters. *width* is the sample width in bytes, either `1`, `2`, `3` or `4`. Both fragments should have the same length. Samples are truncated in case of overflow.
  """
  ...

def adpcm2lin(fragment: Buffer, width: int, state: _AdpcmState | None, /) -> tuple[bytes, _AdpcmState]:
  """
  Decode an Intel/DVI ADPCM coded fragment to a linear fragment. See the description of `lin2adpcm` for details on ADPCM coding. Return a tuple `(sample, newstate)` where the sample has the width specified in *width*.
  """
  ...

def alaw2lin(fragment: Buffer, width: int, /) -> bytes:
  """
  Convert sound fragments in a-LAW encoding to linearly encoded sound fragments. a-LAW encoding always uses 8 bits samples, so *width* refers only to the sample width of the output fragment here.
  """
  ...

def avg(fragment: Buffer, width: int, /) -> int:
  """
  Return the average over all samples in the fragment.
  """
  ...

def avgpp(fragment: Buffer, width: int, /) -> int:
  """
  Return the average peak-peak value over all samples in the fragment. No filtering is done, so the usefulness of this routine is questionable.
  """
  ...

def bias(fragment: Buffer, width: int, bias: int, /) -> bytes:
  """
  Return a fragment that is the original fragment with a bias added to each sample. Samples wrap around in case of overflow.
  """
  ...

def byteswap(fragment: Buffer, width: int, /) -> bytes:
  """
  "Byteswap" all samples in a fragment and returns the modified fragment. Converts big-endian samples to little-endian and vice versa.
  """
  ...

def cross(fragment: Buffer, width: int, /) -> int:
  """
  Return the number of zero crossings in the fragment passed as an argument.
  """
  ...

def findfactor(fragment: Buffer, reference: Buffer, /) -> float:
  """
  Return a factor *F* such that `rms(add(fragment, mul(reference, -F)))` is minimal, i.e., return the factor with which you should multiply *reference* to make it match as well as possible to *fragment*. The fragments should both contain 2-byte samples.
  """
  ...

def findfit(fragment: Buffer, reference: Buffer, /) -> tuple[int, float]:
  """
  Try to match *reference* as well as possible to a portion of *fragment* (which should be the longer fragment). This is (conceptually) done by taking slices out of *fragment*, using `findfactor` to compute the best match, and minimizing the result. The fragments should both contain 2-byte samples.
  """
  ...

def findmax(fragment: Buffer, length: int, /) -> int:
  """
  Search *fragment* for a slice of length *length* samples (not bytes!) with maximum energy, i.e., return *i* for which `rms(fragment[i*2:(i+length)*2])` is maximal. The fragments should both contain 2-byte samples.
  """
  ...

def getsample(fragment: Buffer, width: int, index: int, /) -> int:
  """
  Return the value of sample *index* from the fragment.
  """
  ...

def lin2adpcm(fragment: Buffer, width: int, state: _AdpcmState | None, /) -> tuple[bytes, _AdpcmState]:
  """
  Convert samples to 4 bit Intel/DVI ADPCM encoding. ADPCM coding is an adaptive coding scheme, whereby each 4 bit number is the difference between one sample and the next, divided by a (varying) step. The Intel/DVI ADPCM algorithm has been selected for use by the IMA, so it may well become a standard.
  """
  ...

def lin2alaw(fragment: Buffer, width: int, /) -> bytes:
  """
  Convert samples in the audio fragment to a-LAW encoding and return this as a bytes object. a-LAW is an audio encoding format whereby you get a dynamic range of about 13 bits using only 8 bit samples. It is used by the Sun audio hardware, among others.
  """
  ...

def lin2lin(fragment: Buffer, width: int, newwidth: int, /) -> bytes:
  """
  Convert samples between 1-, 2-, 3- and 4-byte formats.
  """
  ...

def lin2ulaw(fragment: Buffer, width: int, /) -> bytes:
  """
  Convert samples in the audio fragment to u-LAW encoding and return this as a bytes object. u-LAW is an audio encoding format whereby you get a dynamic range of about 14 bits using only 8 bit samples. It is used by the Sun audio hardware, among others.
  """
  ...

def max(fragment: Buffer, width: int, /) -> int:
  """
  Return the maximum of the *absolute value* of all samples in a fragment.
  """
  ...

def maxpp(fragment: Buffer, width: int, /) -> int:
  """
  Return the maximum peak-peak value in the sound fragment.
  """
  ...

def minmax(fragment: Buffer, width: int, /) -> tuple[int, int]:
  """
  Return a tuple consisting of the minimum and maximum values of all samples in the sound fragment.
  """
  ...

def mul(fragment: Buffer, width: int, factor: float, /) -> bytes:
  """
  Return a fragment that has all samples in the original fragment multiplied by the floating-point value *factor*. Samples are truncated in case of overflow.
  """
  ...

def ratecv(fragment: Buffer, width: int, nchannels: int, inrate: int, outrate: int, state: _RatecvState | None, weightA: int=1, weightB: int=0, /) -> tuple[bytes, _RatecvState]:
  """
  Convert the frame rate of the input fragment.
  """
  ...

def reverse(fragment: Buffer, width: int, /) -> bytes:
  """
  Reverse the samples in a fragment and returns the modified fragment.
  """
  ...

def rms(fragment: Buffer, width: int, /) -> int:
  """
  Return the root-mean-square of the fragment, i.e. `sqrt(sum(S_i^2)/n)`.
  """
  ...

def tomono(fragment: Buffer, width: int, lfactor: float, rfactor: float, /) -> bytes:
  """
  Convert a stereo fragment to a mono fragment. The left channel is multiplied by *lfactor* and the right channel by *rfactor* before adding the two channels to give a mono signal.
  """
  ...

def tostereo(fragment: Buffer, width: int, lfactor: float, rfactor: float, /) -> bytes:
  """
  Generate a stereo fragment from a mono fragment. Each pair of samples in the stereo fragment are computed from the mono sample, whereby left channel samples are multiplied by *lfactor* and right channel samples by *rfactor*.
  """
  ...

def ulaw2lin(fragment: Buffer, width: int, /) -> bytes:
  """
  Convert sound fragments in u-LAW encoding to linearly encoded sound fragments. u-LAW encoding always uses 8 bits samples, so *width* refers only to the sample width of the output fragment here.
  """
  ...
