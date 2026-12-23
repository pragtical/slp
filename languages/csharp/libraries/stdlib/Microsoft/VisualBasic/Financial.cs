using Microsoft.VisualBasic;

/// <summary>Contains procedures used to perform financial operations.</summary>
public class Financial {

  /// <summary>Returns a value specifying the depreciation of an asset for a specific time period using the double-declining balance method or some other method you specify.</summary>
  /// <param name="Cost">Required. The initial cost of the asset.</param>
  /// <param name="Salvage">Required. The value of the asset at the end of its useful life.</param>
  /// <param name="Life">Required. The length of useful life of the asset.</param>
  /// <param name="Period">Required. The period for which asset depreciation is calculated.</param>
  /// <param name="Factor">Optional. The rate at which the balance declines. If omitted, 2 (double-declining method) is assumed.</param>
  /// <exception cref="T:System.ArgumentException">`Factor` &lt;= 0, `Salvage` &lt; 0, `Period` &lt;= 0, or `Period` &gt; `Life`.</exception>
  /// <returns>The depreciation of an asset for a specific time period using the double-declining balance method or some other method you specify.</returns>
  public static double DDB(double Cost, double Salvage, double Life, double Period, double Factor = 2);

  /// <summary>Returns a value specifying the future value of an annuity based on periodic, fixed payments and a fixed interest rate.</summary>
  /// <param name="Rate">Required. The interest rate per period. For example, if you get a car loan at an annual percentage rate (APR) of 10 percent and make monthly payments, the rate per period is 0.1/12, or 0.0083.</param>
  /// <param name="NPer">Required. The total number of payment periods in the annuity. For example, if you make monthly payments on a four-year car loan, your loan has a total of 4 x 12 (or 48) payment periods.</param>
  /// <param name="Pmt">Required. The payment to be made each period. Payments usually contain principal and interest that doesn't change over the life of the annuity.</param>
  /// <param name="PV">Optional. The present value (or lump sum) of a series of future payments. For example, when you borrow money to buy a car, the loan amount is the present value to the lender of the monthly car payments you will make. If omitted, 0 is assumed.</param>
  /// <param name="Due">Optional. Object of type `Microsoft.VisualBasic.DueDate` that specifies when payments are due. This argument must be either `DueDate.EndOfPeriod` if payments are due at the end of the payment period, or `DueDate.BegOfPeriod` if payments are due at the beginning of the period. If omitted, `DueDate.EndOfPeriod` is assumed.</param>
  /// <returns>The future value of an annuity based on periodic, fixed payments and a fixed interest rate.</returns>
  public static double FV(double Rate, double NPer, double Pmt, double PV = 0, DueDate Due = 0);

  /// <summary>Returns a value specifying the interest payment for a given period of an annuity based on periodic, fixed payments and a fixed interest rate.</summary>
  /// <param name="Rate">Required. The interest rate per period. For example, if you get a car loan at an annual percentage rate (APR) of 10 percent and make monthly payments, the rate per period is 0.1/12, or 0.0083.</param>
  /// <param name="Per">Required. The payment period in the range 1 through `NPer`.</param>
  /// <param name="NPer">Required. The total number of payment periods in the annuity. For example, if you make monthly payments on a four-year car loan, your loan has a total of 4 x 12 (or 48) payment periods.</param>
  /// <param name="PV">Required. The present value, or value today, of a series of future payments or receipts. For example, when you borrow money to buy a car, the loan amount is the present value to the lender of the monthly car payments you will make.</param>
  /// <param name="FV">Optional. The future value or cash balance you want after you've made the final payment. For example, the future value of a loan is \$0 because that's its value after the final payment. However, if you want to save \$50,000 over 18 years for your child's education, then \$50,000 is the future value. If omitted, 0 is assumed.</param>
  /// <param name="Due">Optional. Object of type `Microsoft.VisualBasic.DueDate` that specifies when payments are due. This argument must be either `DueDate.EndOfPeriod` if payments are due at the end of the payment period, or `DueDate.BegOfPeriod` if payments are due at the beginning of the period. If omitted, `DueDate.EndOfPeriod` is assumed.</param>
  /// <exception cref="T:System.ArgumentException">`Per` &lt;= 0 or `Per` &gt; `NPer`</exception>
  /// <returns>The interest payment for a given period of an annuity based on periodic, fixed payments and a fixed interest rate.</returns>
  public static double IPmt(double Rate, double Per, double NPer, double PV, double FV = 0, DueDate Due = 0);

  /// <summary>Returns a value specifying the internal rate of return for a series of periodic cash flows (payments and receipts).</summary>
  /// <param name="ValueArray">Required. Array of `System.Double` specifying cash flow values. The array must contain at least one negative value (a payment) and one positive value (a receipt).</param>
  /// <param name="Guess">Optional. Object specifying value you estimate will be returned by `IRR`. If omitted, `Guess` is 0.1 (10 percent).</param>
  /// <exception cref="T:System.ArgumentException">Array argument values are invalid or `Guess` &lt;= -1.</exception>
  /// <returns>The internal rate of return for a series of periodic cash flows (payments and receipts).</returns>
  public static double IRR(ref double[] ValueArray, double Guess = 0.1);

  /// <summary>Returns a value specifying the modified internal rate of return for a series of periodic cash flows (payments and receipts).</summary>
  /// <param name="ValueArray">Required. Array of `System.Double` specifying cash-flow values. The array must contain at least one negative value (a payment) and one positive value (a receipt).</param>
  /// <param name="FinanceRate">Required. The interest rate paid as the cost of financing.</param>
  /// <param name="ReinvestRate">Required. The interest rate received on gains from cash reinvestment.</param>
  /// <exception cref="T:System.ArgumentException">Rank of `ValueArray` does not equal 1, `FinanceRate` = -1, or `ReinvestRate` = -1</exception>
  /// <exception cref="T:System.DivideByZeroException">Division by zero has occurred.</exception>
  /// <returns>The modified internal rate of return for a series of periodic cash flows (payments and receipts).</returns>
  public static double MIRR(ref double[] ValueArray, double FinanceRate, double ReinvestRate);

  /// <summary>Returns a value specifying the number of periods for an annuity based on periodic fixed payments and a fixed interest rate.</summary>
  /// <param name="Rate">Required. The interest rate per period. For example, if you get a car loan at an annual percentage rate (APR) of 10 percent and make monthly payments, the rate per period is 0.1/12, or 0.0083.</param>
  /// <param name="Pmt">Required. The payment to be made each period. Payments usually contain principal and interest that does not change over the life of the annuity.</param>
  /// <param name="PV">Required. The present value, or value today, of a series of future payments or receipts. For example, when you borrow money to buy a car, the loan amount is the present value to the lender of the monthly car payments you will make.</param>
  /// <param name="FV">Optional. The future value or cash balance you want after you have made the final payment. For example, the future value of a loan is \$0 because that is its value after the final payment. However, if you want to save \$50,000 over 18 years for your child's education, then \$50,000 is the future value. If omitted, 0 is assumed.</param>
  /// <param name="Due">Optional. Object of type `Microsoft.VisualBasic.DueDate` that specifies when payments are due. This argument must be either `DueDate.EndOfPeriod` if payments are due at the end of the payment period, or `DueDate.BegOfPeriod` if payments are due at the beginning of the period. If omitted, `DueDate.EndOfPeriod` is assumed.</param>
  /// <exception cref="T:System.ArgumentException">`Rate` = 0 and `Pmt` = 0</exception>
  /// <returns>The number of periods for an annuity based on periodic fixed payments and a fixed interest rate.</returns>
  public static double NPer(double Rate, double Pmt, double PV, double FV = 0, DueDate Due = 0);

  /// <summary>Returns a value specifying the net present value of an investment based on a series of periodic cash flows (payments and receipts) and a discount rate.</summary>
  /// <param name="Rate">Required. The discount rate over the length of the period, expressed as a decimal.</param>
  /// <param name="ValueArray">Required. Array of `System.Double` specifying cash flow values. The array must contain at least one negative value (a payment) and one positive value (a receipt).</param>
  /// <exception cref="T:System.ArgumentException">`ValueArray` is `Nothing`, rank of `ValueArray` &lt;&gt; 1, or `Rate` = -1</exception>
  /// <returns>The net present value of an investment based on a series of periodic cash flows (payments and receipts) and a discount rate.</returns>
  public static double NPV(double Rate, ref double[] ValueArray);

  /// <summary>Returns a value specifying the payment for an annuity based on periodic, fixed payments and a fixed interest rate.</summary>
  /// <param name="Rate">Required. The interest rate per period. For example, if you get a car loan at an annual percentage rate (APR) of 10 percent and make monthly payments, the rate per period is 0.1/12, or 0.0083.</param>
  /// <param name="NPer">Required. The total number of payment periods in the annuity. For example, if you make monthly payments on a four-year car loan, your loan has a total of 4 × 12 (or 48) payment periods.</param>
  /// <param name="PV">Required. The present value (or lump sum) that a series of payments to be paid in the future is worth now. For example, when you borrow money to buy a car, the loan amount is the present value to the lender of the monthly car payments you will make.</param>
  /// <param name="FV">Optional. The future value or cash balance you want after you have made the final payment. For example, the future value of a loan is \$0 because that is its value after the final payment. However, if you want to save \$50,000 during 18 years for your child's education, then \$50,000 is the future value. If omitted, 0 is assumed.</param>
  /// <param name="Due">Optional. Object of type `Microsoft.VisualBasic.DueDate` that specifies when payments are due. This argument must be either `DueDate.EndOfPeriod` if payments are due at the end of the payment period, or `DueDate.BegOfPeriod` if payments are due at the beginning of the period. If omitted, `DueDate.EndOfPeriod` is assumed.</param>
  /// <exception cref="T:System.ArgumentException">`NPer` = 0.</exception>
  /// <returns>The payment for an annuity based on periodic, fixed payments and a fixed interest rate.</returns>
  public static double Pmt(double Rate, double NPer, double PV, double FV = 0, DueDate Due = 0);

  /// <summary>Returns a value specifying the principal payment for a given period of an annuity based on periodic fixed payments and a fixed interest rate.</summary>
  /// <param name="Rate">Required. The interest rate per period. For example, if you get a car loan at an annual percentage rate (APR) of 10 percent and make monthly payments, the rate per period is 0.1/12, or 0.0083.</param>
  /// <param name="Per">Required. The payment period in the range 1 through `NPer`.</param>
  /// <param name="NPer">Required. The total number of payment periods in the annuity. For example, if you make monthly payments on a four-year car loan, your loan has a total of 4 x 12 (or 48) payment periods.</param>
  /// <param name="PV">Required. The current value of a series of future payments or receipts. For example, when you borrow money to buy a car, the loan amount is the present value to the lender of the monthly car payments you will make.</param>
  /// <param name="FV">Optional. The future value or cash balance you want after you have made the final payment. For example, the future value of a loan is \$0 because that is its value after the final payment. However, if you want to save \$50,000 over 18 years for your child's education, then \$50,000 is the future value. If omitted, 0 is assumed.</param>
  /// <param name="Due">Optional. Object of type `Microsoft.VisualBasic.DueDate` that specifies when payments are due. This argument must be either `DueDate.EndOfPeriod` if payments are due at the end of the payment period, or `DueDate.BegOfPeriod` if payments are due at the beginning of the period. If omitted, `DueDate.EndOfPeriod` is assumed.</param>
  /// <exception cref="T:System.ArgumentException">`Per` &lt;=0 or `Per` &gt; `NPer`.</exception>
  /// <returns>The principal payment for a given period of an annuity based on periodic fixed payments and a fixed interest rate.</returns>
  public static double PPmt(double Rate, double Per, double NPer, double PV, double FV = 0, DueDate Due = 0);

  /// <summary>Returns a value specifying the present value of an annuity based on periodic, fixed payments to be paid in the future and a fixed interest rate.</summary>
  /// <param name="Rate">Required. The interest rate per period. For example, if you get a car loan at an annual percentage rate (APR) of 10 percent and make monthly payments, the rate per period is 0.1/12, or 0.0083.</param>
  /// <param name="NPer">Required. The total number of payment periods in the annuity. For example, if you make monthly payments on a four-year car loan, your loan has 4 x 12 (or 48) payment periods.</param>
  /// <param name="Pmt">Required. The payment to be made each period. Payments usually contain principal and interest that does not change during the life of the annuity.</param>
  /// <param name="FV">Optional. The future value or cash balance you want after you make the final payment. For example, the future value of a loan is \$0 because that is its value after the final payment. However, if you want to save \$50,000 over 18 years for your child's education, then \$50,000 is the future value. If omitted, 0 is assumed.</param>
  /// <param name="Due">Optional. Object of type `Microsoft.VisualBasic.DueDate` that specifies when payments are due. This argument must be either `DueDate.EndOfPeriod` if payments are due at the end of the payment period, or `DueDate.BegOfPeriod` if payments are due at the beginning of the period. If omitted, `DueDate.EndOfPeriod` is assumed.</param>
  /// <returns>The present value of an annuity based on periodic, fixed payments to be paid in the future and a fixed interest rate.</returns>
  public static double PV(double Rate, double NPer, double Pmt, double FV = 0, DueDate Due = 0);

  /// <summary>Returns a value specifying the interest rate per period for an annuity.</summary>
  /// <param name="NPer">Required. The total number of payment periods in the annuity. For example, if you make monthly payments on a four-year car loan, your loan has a total of 4 * 12 (or 48) payment periods.</param>
  /// <param name="Pmt">Required. The payment to be made each period. Payments usually contain principal and interest that doesn't change over the life of the annuity.</param>
  /// <param name="PV">Required. The present value, or value today, of a series of future payments or receipts. For example, when you borrow money to buy a car, the loan amount is the present value to the lender of the monthly car payments you will make.</param>
  /// <param name="FV">Optional. The future value or cash balance you want after you make the final payment. For example, the future value of a loan is \$0 because that is its value after the final payment. However, if you want to save \$50,000 over 18 years for your child's education, then \$50,000 is the future value. If omitted, 0 is assumed.</param>
  /// <param name="Due">Optional. Object of type `Microsoft.VisualBasic.DueDate` that specifies when payments are due. This argument must be either `DueDate.EndOfPeriod` if payments are due at the end of the payment period, or `DueDate.BegOfPeriod` if payments are due at the beginning of the period. If omitted, `DueDate.EndOfPeriod` is assumed.</param>
  /// <param name="Guess">Optional. The value you estimate is returned by `Rate`. If omitted, `Guess` is 0.1 (10 percent).</param>
  /// <exception cref="T:System.ArgumentException">`NPer` &lt;= 0.</exception>
  /// <returns>The interest rate per period for an annuity.</returns>
  public static double Rate(double NPer, double Pmt, double PV, double FV = 0, DueDate Due = 0, double Guess = 0.1);

  /// <summary>Returns a value specifying the straight-line depreciation of an asset for a single period.</summary>
  /// <param name="Cost">Required. The initial cost of the asset.</param>
  /// <param name="Salvage">Required. The value of the asset at the end of its useful life.</param>
  /// <param name="Life">Required. The length of the useful life of the asset.</param>
  /// <exception cref="T:System.ArgumentException">`Life` = 0.</exception>
  /// <returns>The straight-line depreciation of an asset for a single period.</returns>
  public static double SLN(double Cost, double Salvage, double Life);

  /// <summary>Returns a value specifying the sum-of-years digits depreciation of an asset for a specified period.</summary>
  /// <param name="Cost">Required. The initial cost of the asset.</param>
  /// <param name="Salvage">Required. The value of the asset at the end of its useful life.</param>
  /// <param name="Life">Required. The length of the useful life of the asset.</param>
  /// <param name="Period">Required. The period for which asset depreciation is calculated.</param>
  /// <exception cref="T:System.ArgumentException">`Salvage` &lt; 0, `Period` &gt; `Life`, or `Period` &lt;=0.</exception>
  /// <returns>The sum-of-years digits depreciation of an asset for a specified period.</returns>
  public static double SYD(double Cost, double Salvage, double Life, double Period);
}
