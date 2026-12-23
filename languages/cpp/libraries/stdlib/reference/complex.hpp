/// Qualify names in `std` after including `<complex>`.
namespace std {
  /// Calculates the phase angle (in radians) of the complex number z.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/arg)
  T arg(const std::complex<T>& z);
  /// Calculates the phase angle (in radians) of the complex number z.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/arg)
  float arg(float f);
  /// Calculates the phase angle (in radians) of the complex number z.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/arg)
  FloatingPoint arg(FloatingPoint f);
  /// Calculates the phase angle (in radians) of the complex number z.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/arg)
  double arg(Integer i);
  /// Specializations of std::complex for cv-unqualified standard(until C++23) floating-point types are TriviallyCopyable(since C++23) LiteralTypes for representing and manipulating complex number.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex)
  class complex {
    /// Accesses the imaginary part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/imag)
    T imag();
    /// Accesses the imaginary part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/imag)
    void imag(T value);
    /// Accesses the imaginary part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/imag)
    void imag(float value);
    /// Accesses the imaginary part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/imag)
    void imag(double value);
    /// Accesses the imaginary part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/imag)
    void imag(long double value);
    /// Accesses the real part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/real)
    T real();
    /// Accesses the real part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/real)
    void real(T value);
    /// Accesses the real part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/real)
    void real(float value);
    /// Accesses the real part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/real)
    void real(double value);
    /// Accesses the real part of the complex number.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/real)
    void real(long double value);
  };
  /// Computes the complex conjugate of z by reversing the sign of the imaginary part.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/conj)
  std::complex<T> conj(const std::complex<T>& z);
  /// Computes the complex conjugate of z by reversing the sign of the imaginary part.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/conj)
  std::complex<float> conj(float f);
  /// Computes the complex conjugate of z by reversing the sign of the imaginary part.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/conj)
  std::complex<FloatingPoint> conj(FloatingPoint f);
  /// Computes the complex conjugate of z by reversing the sign of the imaginary part.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/conj)
  std::complex<double> conj(Integer i);
  /// Returns the imaginary part of the complex number z, i.e. z.imag().
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/imag2)
  T imag(const std::complex<T>& z);
  /// Returns the imaginary part of the complex number z, i.e. z.imag().
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/imag2)
  float imag(float f);
  /// Returns the imaginary part of the complex number z, i.e. z.imag().
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/imag2)
  FloatingPoint imag(FloatingPoint f);
  /// Returns the imaginary part of the complex number z, i.e. z.imag().
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/imag2)
  double imag(Integer i);
  /// Returns the squared magnitude of the complex number z.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/norm)
  T norm(const std::complex<T>& z);
  /// Returns the squared magnitude of the complex number z.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/norm)
  float norm(float f);
  /// Returns the squared magnitude of the complex number z.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/norm)
  FloatingPoint norm(FloatingPoint f);
  /// Returns the squared magnitude of the complex number z.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/norm)
  double norm(Integer i);
  /// Returns a complex number with magnitude r and phase angle theta.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/polar)
  std::complex<T> polar(const T& r, const T& theta = T());
  /// Returns the projection of the complex number z onto the Riemann sphere.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/proj)
  std::complex<T> proj(const std::complex<T>& z);
  /// Returns the projection of the complex number z onto the Riemann sphere.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/proj)
  std::complex<float> proj(float f);
  /// Returns the projection of the complex number z onto the Riemann sphere.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/proj)
  std::complex<FloatingPoint> proj(FloatingPoint f);
  /// Returns the projection of the complex number z onto the Riemann sphere.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/proj)
  std::complex<double> proj(Integer i);
  /// Returns the real part of the complex number z, i.e. z.real().
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/real2)
  T real(const std::complex<T>& z);
  /// Returns the real part of the complex number z, i.e. z.real().
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/real2)
  float real(float f);
  /// Returns the real part of the complex number z, i.e. z.real().
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/real2)
  FloatingPoint real(FloatingPoint f);
  /// Returns the real part of the complex number z, i.e. z.real().
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/complex/real2)
  double real(Integer i);
}
