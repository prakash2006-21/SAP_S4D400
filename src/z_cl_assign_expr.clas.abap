CLASS z_cl_assign_expr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z_cl_assign_expr IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  "Calculate the total marks and percentage of a student.
*  DATA: maths type i,
*        science type i,
*        english type i,
*        tamil TYPE i,
*        social type i.
*
*   maths = 85.
*   science = 78.
*   english = 90.
*   tamil = 88.
*   social = 80.
*   DATA Total_marks type p decimals 2.
*   Total_marks = maths + science + english + tamil + social.
*   DATA percentage type p decimals 2.
*   Percentage = ( Total_marks * 100 ) / 500 .
*
*   out->write( |Calculate the total marks and percentage of a student| ).
*   out->write( |Total Marks: { total_marks }| ).
*   out->write( |Percentage: { percentage }| ).
*"-----------------------------------------------------------------------------------------------------------------
*  DATA: basic_salary TYPE i,
*      hra          TYPE i,
*      da           TYPE i,
*      pf           TYPE i.
*
*  basic_salary = 25000.
*  hra          = 5000.
*  da           = 3000.
*  pf           = 2000.
*
*  DATA netsalary    TYPE p DECIMALS 2.
*  DATA annualsalary TYPE p DECIMALS 2.
*
*  netsalary    = basic_salary + hra + da - pf.
*  annualsalary = netsalary * 12.
*
*  out->write( 'Calculate the net salary of an employee' ).
*  out->write( |Net Salary    : { netsalary }| ).
*  out->write( |Annual Salary : { annualsalary }| ).

  "---------------------------------------------------------------------------------------------------------------

*    TYPES t_result TYPE p LENGTH 8 DECIMALS 2.
     TYPES t_result TYPE p LENGTH 8 DECIMALS 0.
*    TYPES t_result TYPE i.

    DATA result TYPE t_result.
    DATA result1 TYPE t_result.
    DATA result2 TYPE t_result.
    DATA result3 TYPE t_result.
    DATA result4 TYPE t_result.
    DATA result5 TYPE t_result.
    DATA result6 TYPE t_result.
    DATA result7 TYPE t_result.

    result = 2 + 3.
    result1 = 2 - 3.
    result2 = 2 * 3.
    result3 = 2 / 3.

    result4 = sqrt( 2 ).
    result5 = ipow( base = 2 exp = 3 ).

    result6 = ( 8 * 7 - 6 ) / ( 5 + 4 ).
   result7 = 8 * 7 - 6 / 5 + 4.

    out->write( result ).
   out->write( result1 ).
   out->write( result2 ).
   out->write( result3 ).
   out->write( result4 ).
   out->write( result5 ).
   out->write( result6 ).
   out->write( result7 ).

  ENDMETHOD.
ENDCLASS.
