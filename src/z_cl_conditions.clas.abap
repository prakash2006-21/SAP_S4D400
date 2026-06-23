CLASS z_cl_conditions DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z_cl_conditions IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  " Scenario: classify an exam score
*  data lv_score TYPE i value 75.
*
*  if lv_score >= 90.
*    out->write( 'A - Excellent' ).
*  elseif lv_score >= 75.
*    out->write( 'B - Good' ).
*  elseif lv_score >= 60.
*    out->write( 'C - Average' ).
*  else.
*    out->write( 'F - Failed' ).
*  endif.

       "(OR)

*DATA lv_score TYPE i VALUE 75.
*DATA lv_grade TYPE string.
*
*IF lv_score >= 90.
*  lv_grade = 'A - Excellent'.
*
*ELSEIF lv_score >= 75.
*  lv_grade = 'B - Good'.  "← runs
*
*ELSEIF lv_score >= 60.
*  lv_grade = 'C - Average'.
*
*ELSE.
*  lv_grade = 'F - Failed'.
*
*ENDIF.
*
*out->write( lv_grade ).

*-------------------------------------------------------------------------------------------
    DATA lv_age    TYPE i      VALUE 25.
    DATA lv_salary TYPE i      VALUE 50000.
    DATA lv_name   TYPE string VALUE 'Bob'.

*--------------------------------------------------------------------
* AND Operator
*--------------------------------------------------------------------
    IF lv_age >= 18 AND lv_salary >= 30000.
      out->write( 'Loan eligible' ).
    ENDIF.

*--------------------------------------------------------------------
* OR Operator
*--------------------------------------------------------------------
    IF lv_age < 18 OR lv_salary > 40000.
      out->write( 'Special applicant' ).
    ENDIF.

*--------------------------------------------------------------------
* NOT Operator
*--------------------------------------------------------------------
    IF NOT lv_age < 18.
      out->write( |Age: { lv_age }| ).
    ENDIF.

*--------------------------------------------------------------------
* BETWEEN Operator
*--------------------------------------------------------------------
    IF lv_age BETWEEN 20 AND 30.
      out->write( 'Age is in 20s' ).
    ENDIF.

*--------------------------------------------------------------------
* IS INITIAL Operator
*--------------------------------------------------------------------
    DATA lv_city TYPE string VALUE 'Chennai'.

    IF lv_city IS INITIAL.
      out->write( lv_city ). "------------it always set the variable value as empty.
    ENDIF.

*--------------------------------------------------------------------
* IS NOT INITIAL Operator
*--------------------------------------------------------------------
    IF lv_salary IS NOT INITIAL.
      out->write( |Salary: { lv_salary }| ).
    ENDIF.

*--------------------------------------------------------------------
* Combined Condition
*--------------------------------------------------------------------
    IF NOT lv_age < 18
       AND lv_salary > 30000
       OR lv_city IS INITIAL.

      out->write( 'Combined Condition is TRUE' ).
    ENDIF.
*--------------------------------------------------------------------
* contains( ),Ignore Case,line_exists( )
*--------------------------------------------------------------------
DATA lv_text TYPE string VALUE 'ABAP Programming'.

IF contains( val = lv_text sub = 'ABAP' ).
  out->write( 'Found' ).
ENDIF.


IF contains(
     val  = lv_text
     sub  = 'abap'
     case = abap_false ).

  out->write( 'Found' ).

ENDIF.

DATA lt_num TYPE TABLE OF i.

lt_num = VALUE #( ( 10 ) ( 20 ) ( 30 ) ).

IF line_exists( lt_num[ table_line = 20 ] ).
  out->write( '20 Exists' ).
ENDIF.


*--------------------------------------------------------------------
*line_exists() Example with Structure
*--------------------------------------------------------------------
TYPES:
  BEGIN OF ty_emp,
    id   TYPE i,
    name TYPE string,
  END OF ty_emp.

DATA lt_emp TYPE TABLE OF ty_emp.

lt_emp = VALUE #(
  ( id = 1 name = 'John' )
  ( id = 2 name = 'Bob' )
).

IF line_exists( lt_emp[ id = 2 ] ).
  out->write( 'Employee Found' ).
ENDIF.
  ENDMETHOD.
ENDCLASS.
