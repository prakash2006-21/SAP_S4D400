CLASS z_cl_case DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z_cl_case IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  " Day-of-week lookup
DATA lv_day TYPE i VALUE 3.

CASE lv_day.
  WHEN 1.  out->write( 'Monday'    ).
  WHEN 2.  out->write( 'Tuesday'   ).
  WHEN 3.  out->write( 'Wednesday' ). "← runs
  WHEN 4.  out->write( 'Thursday'  ).
  WHEN 5.  out->write( 'Friday'    ).
  WHEN OTHERS.
           out->write( 'Weekend'   ).
ENDCASE.
  ENDMETHOD.
ENDCLASS.
