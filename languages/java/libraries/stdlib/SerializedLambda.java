import java.lang.invoke.SerializedLambda;

/**
 * Serialized form of a lambda expression.
 */
public class SerializedLambda extends Serializable {

  /**
   * Create a `SerializedLambda` from the low-level information present at the lambda factory site.
   * @param capturingClass The class in which the lambda expression appears
   * @param functionalInterfaceClass Name, in slash-delimited form, of static type of the returned lambda object
   * @param functionalInterfaceMethodName Name of the functional interface method for the present at the lambda factory site
   * @param functionalInterfaceMethodSignature Signature of the functional interface method present at the lambda factory site
   * @param implMethodKind Method handle kind for the implementation method
   * @param implClass Name, in slash-delimited form, for the class holding the implementation method
   * @param implMethodName Name of the implementation method
   * @param implMethodSignature Signature of the implementation method
   * @param instantiatedMethodType The signature of the primary functional interface method after type variables are substituted with their instantiation from the capture site
   * @param capturedArgs The dynamic arguments to the lambda factory site, which represent variables captured by the lambda
   */
  public SerializedLambda(Class<?> capturingClass, String functionalInterfaceClass, String functionalInterfaceMethodName, String functionalInterfaceMethodSignature, int implMethodKind, String implClass, String implMethodName, String implMethodSignature, String instantiatedMethodType, Object[] capturedArgs);

  /**
   * Get the name of the class that captured this lambda.
   * @return the name of the class that captured this lambda
   */
  public String getCapturingClass();

  /**
   * Get the name of the invoked type to which this lambda has been converted
   * @return the name of the functional interface class to which this lambda has been converted
   */
  public String getFunctionalInterfaceClass();

  /**
   * Get the name of the primary method for the functional interface to which this lambda has been converted.
   * @return the name of the primary methods of the functional interface
   */
  public String getFunctionalInterfaceMethodName();

  /**
   * Get the signature of the primary method for the functional interface to which this lambda has been converted.
   * @return the signature of the primary method of the functional interface
   */
  public String getFunctionalInterfaceMethodSignature();

  /**
   * Get the name of the class containing the implementation method.
   * @return the name of the class containing the implementation method
   */
  public String getImplClass();

  /**
   * Get the name of the implementation method.
   * @return the name of the implementation method
   */
  public String getImplMethodName();

  /**
   * Get the signature of the implementation method.
   * @return the signature of the implementation method
   */
  public String getImplMethodSignature();

  /**
   * Get the method handle kind (see `MethodHandleInfo`) of the implementation method.
   * @return the method handle kind of the implementation method
   */
  public int getImplMethodKind();

  /**
   * Get the signature of the primary functional interface method after type variables are substituted with their instantiation from the capture site.
   * @return the signature of the primary functional interface method after type variable processing
   */
  public String getInstantiatedMethodType();

  /**
   * Get the count of dynamic arguments to the lambda capture site.
   * @return the count of dynamic arguments to the lambda capture site
   */
  public int getCapturedArgCount();

  /**
   * Get a dynamic argument to the lambda capture site.
   * @param i the argument to capture
   * @return a dynamic argument to the lambda capture site
   */
  public Object getCapturedArg(int i);

  /**
   * Return a textual representation of this `SerializedLambda` for diagnostics. Avoid relying on its exact formatting for persistence.
   */
  public String toString();
}
