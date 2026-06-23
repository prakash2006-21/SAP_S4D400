CLASS z_cl_exception DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z_cl_exception IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  out->write( 'Example 1: Conversion Error' ).
  out->write( '=============================================' ).
  DATA result type i.
  DATA c_text TYPE string VALUE 'ABC'.
  try.
    result = c_text.
    out->write( |Result : { result }| ).
  catch cx_sy_conversion_no_number.
    out->write( |Error: { c_text } is not a number!| ).
  endtry.
  out->write( '=============================================' ).


   out->write( 'Example 2: Division by Zero' ).
   out->write( '=============================================' ).
   data c_number TYPE i VALUE 0.
   DATA result1 type i.

   try.
   result1 = 15 / c_number.
   out->write( |Result : { result1 }| ).
   catch cx_sy_zerodivide.
   out->write( |Error: Division by { c_number } is not defined!| ).
   out->write( '=============================================' ).
   endtry.


   out->write( 'Example 3: Internal Table Line Not Found' ).
   out->write( '=============================================' ).
   data lt_number type TABLE of i.
   append 123 to lt_number.
   CONSTANTS c_index TYPE i VALUE 2.
   DATA result2 type i.

   try.
     result2 = lt_number[ c_index ].
     out->write( result2 ).
    catch cx_sy_itab_line_not_found.
      out->write( |Error: Itab has less than 2 rows!| ).
   endtry.
   out->write( '=============================================' ).


  ENDMETHOD.
ENDCLASS.
